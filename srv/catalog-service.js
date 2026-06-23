module.exports = srv => {
  srv.after('READ', 'Books', async results => {
    for (const b of Array.isArray(results) ? results : [results]) {
      if (b.availableCopies === 0) b.stockCriticality = 1;
      else if (b.availableCopies <= 3) b.stockCriticality = 2;
      else b.stockCriticality = 3;

      b.avgRating = 4.5;
    }
  });
};