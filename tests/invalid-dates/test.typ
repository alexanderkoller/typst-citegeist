#import "/tests/test-lib.typ": load-bibliography

#let source = "
@book{mixed, year={c1988}, eventdate={bad}, origdate={1900}}
@misc{explicit, date={bad}, year={1999}}
@misc{valid, year={2024}}
@misc{undated, title={Undated}}
"
#let bib = load-bibliography(source)
#assert.eq(bib, load-bibliography(source, on-invalid-date: "report"))
#assert.eq(bib.mixed.fields.year, "c1988")
#assert.eq(bib.mixed.parsed_dates.origdate.start.year, 1900)
#assert("date" not in bib.mixed.parsed_dates)
#assert(bib.mixed.date_errors.date.len() > 0)
#assert(bib.mixed.date_errors.eventdate.len() > 0)
#assert.eq(bib.explicit.fields.year, "1999")
#assert.eq(bib.explicit.parsed_dates, (:))
#assert("date" in bib.explicit.date_errors)
#assert.eq(bib.valid.date_errors, (:))
#assert.eq(bib.undated.date_errors, (:))
#assert.eq(bib.undated.parsed_dates, (:))
#assert.eq(load-bibliography("@misc{valid, year={2024}}", on-invalid-date: "error")
  .valid.parsed_dates.date.start.year, 2024)
