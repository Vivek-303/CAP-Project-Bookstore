const cds = require('@sap/cds')

module.exports = class BooksApp extends cds.ApplicationService {
  init() {

    const { Books } = cds.entities('BooksApp')

    this.before('READ', Books, async (req) => {
      console.log('Before Read Books', req.data)
    })

    this.on('addDiscount', async () => {
      await UPDATE(Books)
        .set({
          price: { func: 'ROUND', args: [{ xpr: [{ ref: ['price'] }, '*', { val: 0.9 }] }, { val: 2 }] }
       })
    })    

    this.on('addStock', Books, async (req) => {
      //      console.log(req.params)
      const bookid = req.params[0].ID
      await UPDATE(Books)
        .set({ stock: { '+=': 1 } })
        .where({ ID: bookid })
      //      console.log('Add Stock called')
    })

    this.on('changePublishDate', Books, async (req) => {
      //      console.log(req.data)
      //      console.log(req.params)
      const bookid = req.params[0].ID
      await UPDATE(Books)
        .set({ publishedAt: req.data.newDate })
        .where({ ID: bookid })
    })

    this.on('changeStatus', Books, async (req) => {
      console.log(req.data.newStatus)
      //      console.log(req.params)
      const bookid = req.params[0].ID
      await UPDATE(Books)
        .set({ status_BookStatusCode: req.data.newStatus })
        .where({ ID: bookid })
    })

    this.after('READ', Books, async (books, req) => {
      console.log('After READ Books', books)
    })

    return super.init()
  }
}
