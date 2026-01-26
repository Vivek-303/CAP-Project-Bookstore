using BooksApp as service from '../../srv/service';
annotate service.Authors with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : name,
            Label : '{i18n>Name}',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Attachments}',
            ID : 'Attachments',
            Target : '@UI.FieldGroup#Attachments',
        },
    ],
    UI.FieldGroup #i18nEbookSection : {
        $Type : 'UI.FieldGroupType',
        Data : [
            
        ],
    },
    UI.FieldGroup #Attachments : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
);

