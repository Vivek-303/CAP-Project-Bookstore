using {
    cuid,
    managed,
    sap.common.Currencies
} from '@sap/cds/common';

using { Attachments } from '@cap-js/attachments';

namespace appl.db;

entity Books : cuid, managed {
    title       : String(40);
    author      : Association to Authors;
    genre       : Association to Genres;
    publishedAt : Date;
    pages       : Integer;
    price       : Decimal(9, 2);
    currency    : Association to Currencies;
    stock       : Integer;
    status      : Association to BookStatus;
    Chapters    : Composition of many Chapters
                      on Chapters.book = $self;
}

entity Genres {
    key code        : String;
        description : String;
}

entity BookStatus {
    key BookStatusCode : String(1) enum {
            Available = 'A';
            Low_Stock = 'L';
            Unavailable = 'U'
        }
        Criticality    : Integer;
        display_text   : String(15);
}

entity Authors : cuid, managed {
    name  : String(40);
    // filename: String;
    // filetype: String @Core.IsMediaType;
    // content: LargeBinary @Core.MediaType : filetype
    //                      @Core.ContentDisposition.Filename : filename;
    attachments: Composition of many Attachments;                     
    books : Association to many Books
                on books.author = $self;
}

entity Chapters : cuid, managed {
    key book     : Association to Books;
        pgnumber : Integer;
        title    : String(50);
        pages    : Integer;
}
