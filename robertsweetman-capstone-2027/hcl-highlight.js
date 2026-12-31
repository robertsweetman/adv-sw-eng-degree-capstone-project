// mdBook's bundled highlight.js has no Terraform/HCL grammar, so register one
// and re-highlight ```terraform, ```hcl and ```tf blocks. Loaded via
// additional-js after book.js, so it also applies to print.html (PDF).
(function () {
  if (typeof hljs === 'undefined') {
    return;
  }

  hljs.registerLanguage('hcl', function (hljs) {
    var NUMBER = { className: 'number', begin: /\b\d+(\.\d+)?([eE][+-]?\d+)?\b/, relevance: 0 };
    var INTERPOLATION = { className: 'subst', begin: /[$%]\{/, end: /\}/, contains: [] };
    var STRING = {
      className: 'string',
      begin: /"/,
      end: /"/,
      contains: [hljs.BACKSLASH_ESCAPE, INTERPOLATION]
    };
    var HEREDOC = {
      className: 'string',
      begin: /<<-?\s*(EOF|EOT|EOH|EOS)\s*$/,
      end: /^\s*(EOF|EOT|EOH|EOS)\b/,
      contains: [INTERPOLATION]
    };
    var FUNCTION_CALL = { className: 'built_in', begin: /\b[a-z_][a-z0-9_]*(?=\()/, relevance: 0 };
    var KEYWORDS = {
      keyword: 'resource data variable output locals module provider terraform ' +
        'moved import removed check lifecycle dynamic for_each for in if',
      literal: 'true false null'
    };

    INTERPOLATION.contains = [NUMBER, STRING, FUNCTION_CALL];
    INTERPOLATION.keywords = KEYWORDS;

    return {
      name: 'HCL',
      aliases: ['terraform', 'tf'],
      keywords: KEYWORDS,
      contains: [
        hljs.HASH_COMMENT_MODE,
        hljs.C_LINE_COMMENT_MODE,
        hljs.C_BLOCK_COMMENT_MODE,
        HEREDOC,
        STRING,
        NUMBER,
        FUNCTION_CALL,
        { className: 'attr', begin: /^\s*[A-Za-z_][\w-]*(?=\s*=(?!=))/ }
      ]
    };
  });

  var selector = 'code.language-terraform, code.language-hcl, code.language-tf';
  Array.prototype.forEach.call(document.querySelectorAll(selector), function (block) {
    block.textContent = block.textContent;
    hljs.highlightBlock(block);
    block.classList.add('hljs');
  });
})();
