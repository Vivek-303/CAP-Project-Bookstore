using {appl.db as db} from '../db/schema';

service BooksApp {
    entity Books      as projection on db.Books;
    entity Authors    as projection on db.Authors;
    entity Chapters   as projection on db.Chapters;
    entity BookStatus as projection on db.BookStatus;
    entity GenresVH   as projection on db.Genres;
}

annotate BooksApp.Books with @odata.draft.enabled;
