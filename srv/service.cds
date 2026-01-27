using {appl.db as db} from '../db/schema';

service BooksApp {
            @(restrict: [
        {
            grant: [
                'READ',
                'WRITE'
            ],
            to   : 'admin'
        },
        {
            grant: 'READ',
            to   : 'read-access'
        }
    ])
    entity Books      as projection on db.Books
                         // Bound Actions
        actions {
            @(Common.SideEffects: {TargetProperties: ['stock']})
            action addStock();
            action changePublishDate(newDate: Date);
            @(Common.SideEffects: {TargetEntities: ['in']})
            action changeStatus( @(Common: {
                                     ValueListWithFixedValues: true,
                                     Label                   : 'New Status',
                                     ValueList               : {
                                         $Type         : 'Common.ValueListType',
                                         CollectionPath: 'BookStatus',
                                         Parameters    : [{
                                             $Type            : 'Common.ValueListParameterInOut',
                                             LocalDataProperty: newStatus,
                                             ValueListProperty: 'BookStatusCode',
                                         }, ],
                                     },
                                 }) newStatus: String);
        };

    // Unbound Action
    @(Common.SideEffects: {TargetEntities: ['/BooksApp.EntityContainer/Books']})
    @(requires: 'action-user')
    action addDiscount();

    entity Authors    as projection on db.Authors;
    entity Chapters   as projection on db.Chapters;
    entity BookStatus as projection on db.BookStatus;
    entity GenresVH   as projection on db.Genres;
}

annotate BooksApp.Books with @odata.draft.enabled;

annotate BooksApp.Authors with @(
    odata.draft.enabled,
    requires: 'admin'
);
