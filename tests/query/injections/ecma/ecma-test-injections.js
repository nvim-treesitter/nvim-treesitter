html`<p></p>`;
   // ^ @html
html(`<p></p>`);
   // ^ @html
svg`<p></p>`;
   // ^ @html
svg(`<p></p>`);
   // ^ @html

html`<div>${body}</div>`;
//    ^ @html
//                ^ @html

css`color: ${color};`;
//  ^ @styled

// content after a substitution is part of the injected document
`#graphql query B { b ${frag} c }`;
//        ^ @graphql
//                            ^ @graphql
