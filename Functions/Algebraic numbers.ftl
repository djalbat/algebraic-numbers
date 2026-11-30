import isArgumentTermDecimalNaturalNumber from "polynomials";

Boolean isTermAlgebraicNumber(Node termNode, Node indeterminateTermNode) {
  { List<Node> childNodes } = termNode;

  Boolean termAlgebraicNumber = apply(childNodes, [
    isArgumentTermDecimalNaturalNumber,            
    isOrdinalSuffix,                        
    isRootWord,                             
    isOfWord,                               
    isArgumentTermMinimalIntegerPolynomial  
  ], indeterminateTermNode);

  return termAlgebraicNumber;
}

Boolean isTermMinimalIntegerPolynomial(Node termNode, Node indeterminateTermNode) {
  Boolean termMinimalIntegerPolynomial = false;

  return termMinimalIntegerPolynomial;
}

Boolean isArgumentTermMinimalIntegerPolynomial(Node argumentNode, Node indeterminateTermNode) {
  Node termNode = nodeQuery(argumentNode, "/argument/term!");

  Boolean isArgumentTermMinimalIntegerPolynomial = 

    if (termNode != null) {
      Boolean termMinimalIntegerPolynomial = isTermMinimalIntegerPolynomial(termNode, indeterminateTermNode);

      return termMinimalIntegerPolynomial;
    }

    else
      false
  ;

  return isArgumentTermMinimalIntegerPolynomial;
}

Boolean isOrdinalSuffix(Node node, Node indeterminateTermNode) {
  { Boolean terminal } = node;

  Boolean ordinalSuffix = 

    if (terminal) {
      Node terminalNode = node;

      { String content } = terminalNode;

      Boolean ordinalSuffix = ((content == "𝘴𝘵") || (content == "𝘯𝘥") || (content == "𝘳𝘥") || (content == "𝘵𝘩"));

      return ordinalSuffix;
    }
    else
      false

  ;

  return ordinalSuffix;
}

Boolean isRootWord(Node node, Node indeterminateTermNode) {
  { Boolean terminal } = node;

  Boolean rootWord = 

    if (terminal) {
      Node terminalNode = node;

      { String content } = terminalNode;

      Boolean rootWord = (content == "𝘳𝘰𝘰𝘵");

      return rootWord;
    }
    else
      false

  ;

  return rootWord;
}

Boolean isOfWord(Node node, Node indeterminateTermNode) {
  { Boolean terminal } = node;

  Boolean ofWord = 

    if (terminal) {
      Node terminalNode = node;

      { String content } = terminalNode;

      Boolean ofWord = (content == "𝘰𝘧");

      return ofWord;
    }
    else
      false

  ;

  return ofWord;
}
