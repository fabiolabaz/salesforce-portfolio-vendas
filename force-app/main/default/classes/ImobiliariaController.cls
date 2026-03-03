public class ImobiliariaController {
    
    public Integer quartos {get; set;}
    public Integer banheiro {get; set;}
    public Integer sala {get; set;}
    public Integer suite {get; set;}
    public Integer cozinha {get; set;}
    public Integer garagem {get; set;}
    public Decimal valor {get; set;}
    public String tipoImovel {get; set;}

    // ===============================
    // PICKLIST DINÂMICA
    // ===============================
    public List<SelectOption> getMinhasOpcoes() {
        
        List<SelectOption> optionsToReturn = new List<SelectOption>();
        optionsToReturn.add(new SelectOption('', '-- Selecione --'));
        
        Schema.DescribeFieldResult describeResult = Imoveis__c.Tipo_do_Imovel__c.getDescribe();
        List<Schema.PicklistEntry> entries = describeResult.getPicklistValues();
        
        for (Schema.PicklistEntry pEntry : entries) {
            if (pEntry.isActive()) {
                optionsToReturn.add(
                    new SelectOption(pEntry.getValue(), pEntry.getLabel())
                );
            }
        }
        
        return optionsToReturn;
    }

    // ===============================
    // SALVAR REGISTRO
    // ===============================
    public PageReference salvarImoveis() {
        
        try {

            if(String.isBlank(tipoImovel)){
                
                ApexPages.addMessage(
                    new ApexPages.Message(
                        ApexPages.Severity.ERROR,
                        'Selecione o tipo do imóvel.'
                    )
                );
                return null;
            }

            Imoveis__c objImoveis = new Imoveis__c(
                Quartos__c = quartos,
                Banheiro__c = banheiro,
                Sala__c = sala,
                Suite__c = suite,
                Cozinha__c = cozinha,
                Garagem__c = garagem,
                Valor__c = valor,
                Tipo_do_Imovel__c = tipoImovel
            );

            insert objImoveis;

            ApexPages.addMessage(
                new ApexPages.Message(
                    ApexPages.Severity.CONFIRM,
                    'Imóvel cadastrado com sucesso!'
                )
            );

            limparCampos();

        } catch (Exception e) {

            ApexPages.addMessage(
                new ApexPages.Message(
                    ApexPages.Severity.ERROR,
                    'Erro ao salvar: ' + e.getMessage()
                )
            );
        }

        return null;
    }

    // ===============================
    // LIMPAR CAMPOS
    // ===============================
    private void limparCampos(){
        quartos = null;
        banheiro = null;
        sala = null;
        suite = null;
        cozinha = null;
        garagem = null;
        valor = null;
        tipoImovel = null;
    }
}