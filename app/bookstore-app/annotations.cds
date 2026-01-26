using BooksApp as service from '../../srv/service';
annotate service.Books with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : '{i18n>PublishedAt}',
                Value : publishedAt,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Pages}',
                Value : pages,
            },
            {
                $Type : 'UI.DataField',
                Value : genre_code,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Price}',
                Value : price,
            },
            {
                $Type : 'UI.DataField',
                Value : currency_code,
                Label : '{i18n>Currency}',
            },
            {
                $Type : 'UI.DataField',
                Value : status_BookStatusCode,
                Criticality : status.Criticality,
                CriticalityRepresentation : #WithIcon,
            },
            {
                $Type : 'UI.DataField',
                Value : stock,
                Label : '{i18n>Stock}',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : '{i18n>GeneralInformation}',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>EntryInformation}',
            ID : 'EntryInformation',
            Target : '@UI.FieldGroup#EntryInformation',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Chapters}',
            ID : 'i18nChapters',
            Target : 'Chapters/@UI.LineItem#i18nChapters',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Title}',
            Value : title,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Genre}',
            Value : genre_code,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>PublishedAt}',
            Value : publishedAt,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Pages}',
            Value : pages,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Price}',
            Value : price,
        },
        {
            $Type : 'UI.DataField',
            Value : currency_code,
            Label : '{i18n>Currency}',
        },
        {
            $Type : 'UI.DataField',
            Value : status_BookStatusCode,
            Label : '{i18n>Status}',
            Criticality : status.Criticality,
        },
        {
            $Type : 'UI.DataField',
            Value : stock,
            Label : '{i18n>Stock}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'BooksApp.addStock',
            Label : '{i18n>AddStock}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'BooksApp.EntityContainer/addDiscount',
            Label : '{i18n>10Discount}',
        },
    ],
    UI.SelectionFields : [
        title,
        status_BookStatusCode,
    ],
    UI.HeaderInfo : {
        TypeName : '{i18n>Book}',
        TypeNamePlural : '{i18n>Books}',
        Title : {
            $Type : 'UI.DataField',
            Value : title,
        },
        Description : {
            $Type : 'UI.DataField',
            Value : genre_code,
        },
        TypeImageUrl : 'sap-icon://course-book',
    },
    UI.FieldGroup #EntryInformation : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : createdAt,
            },
            {
                $Type : 'UI.DataField',
                Value : createdBy,
            },
            {
                $Type : 'UI.DataField',
                Value : modifiedAt,
            },
            {
                $Type : 'UI.DataField',
                Value : modifiedBy,
            },
        ],
    },
    UI.Identification : [
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'BooksApp.addStock',
            Label : '{i18n>AddStock}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'BooksApp.changePublishDate',
            Label : '{i18n>ChangePublishDate}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'BooksApp.changeStatus',
            Label : '{i18n>ChangeStatus}',
        },
    ],
);

annotate service.Books with {
    author @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Authors',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : author_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
        ],
    }
};

annotate service.Books with {
    genre @(
        Common.Label : '{i18n>Genre}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'GenresVH',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : genre_code,
                    ValueListProperty : 'code',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
        )
};

annotate service.Books with {
    title @Common.Label : '{i18n>Title}'
};

annotate service.Chapters with @(
    UI.LineItem #i18nChapters : [
        {
            $Type : 'UI.DataField',
            Value : book.Chapters.title,
            Label : '{i18n>Title}',
        },
        {
            $Type : 'UI.DataField',
            Value : book.Chapters.pages,
            Label : '{i18n>Pages}',
        },
        {
            $Type : 'UI.DataField',
            Value : book.Chapters.pgnumber,
            Label : '{i18n>PageNumbers}',
        },
    ]
);

annotate service.Books with {
    status @(
        Common.Label : '{i18n>AvailabilityStatus}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'BookStatus',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : status_BookStatusCode,
                    ValueListProperty : 'BookStatusCode',
                },
            ],
            PresentationVariantQualifier : 'vh_Books_status',
        },
        Common.ValueListWithFixedValues : true,
        Common.ExternalID : status.display_text,
        )
};

annotate service.BookStatus with @(
    UI.PresentationVariant #vh_Books_status : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : BookStatusCode,
                Descending : false,
            },
        ],
    }
);

annotate service.Books with {
    currency @Common.ValueListWithFixedValues : true
};

annotate service.GenresVH with {
    code @(
        Common.Text : description,
        Common.Text.@UI.TextArrangement : #TextFirst,
)};

annotate service.BookStatus with {
    BookStatusCode @Common.Text : display_text
};

