sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"bookstoreapp/test/integration/pages/BooksList",
	"bookstoreapp/test/integration/pages/BooksObjectPage"
], function (JourneyRunner, BooksList, BooksObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('bookstoreapp') + '/test/flpSandbox.html#bookstoreapp-tile',
        pages: {
			onTheBooksList: BooksList,
			onTheBooksObjectPage: BooksObjectPage
        },
        async: true
    });

    return runner;
});

