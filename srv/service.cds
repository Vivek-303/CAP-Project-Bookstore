using {appl.db as db} from '../db/schema';

service BooksApp {
    entity Books      as projection on db.Books
        actions {
            action addStock();
            action changePublishDate(newDate: Date);
            action changeStatus(@(Common:{ 
                ValueListWithFixedValues : true,
                Text : status.display_text,
                Text.@UI.TextArrangement : #TextOnly,
                Label: 'New Status',
                ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'BookStatus',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : newStatus,
                    ValueListProperty : 'BookStatusCode',
                },
            ],
          },
            } )newStatus: String);
        };

    entity Authors    as projection on db.Authors;
    entity Chapters   as projection on db.Chapters;
    entity BookStatus as projection on db.BookStatus;
    entity GenresVH   as projection on db.Genres;
}

annotate BooksApp.Books with @odata.draft.enabled;
