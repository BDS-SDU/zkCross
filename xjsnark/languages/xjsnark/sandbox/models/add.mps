<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:e6cfdf98-8239-4b69-aba2-60452f689cce(add)">
  <persistence version="9" />
  <languages>
    <use id="0688d542-e2a3-492c-a31f-0e921fd6a8fb" name="xjsnark" version="0" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="4" />
  </languages>
  <imports>
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
    <import index="guwi" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.io(JDK/)" />
    <import index="i7c3" ref="r:52bbbb74-d104-4f43-a0fb-72deed8f0f4a(xjsnark.zksnarkverify)" />
    <import index="xlxw" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.math(JDK/)" />
    <import index="85wc" ref="1e4d45b9-368c-4e87-8555-ad69375f82e7/java:backend.config(xjsnark.runtime/)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1215693861676" name="jetbrains.mps.baseLanguage.structure.BaseAssignmentExpression" flags="nn" index="d038R">
        <child id="1068498886297" name="rValue" index="37vLTx" />
        <child id="1068498886295" name="lValue" index="37vLTJ" />
      </concept>
      <concept id="1465982738277781862" name="jetbrains.mps.baseLanguage.structure.PlaceholderMember" flags="ng" index="2tJIrI" />
      <concept id="1224848483129" name="jetbrains.mps.baseLanguage.structure.IBLDeprecatable" flags="ng" index="IEa8$">
        <property id="1224848525476" name="isDeprecated" index="IEkAT" />
      </concept>
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1145552977093" name="jetbrains.mps.baseLanguage.structure.GenericNewExpression" flags="nn" index="2ShNRf">
        <child id="1145553007750" name="creator" index="2ShVmc" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1081236700938" name="jetbrains.mps.baseLanguage.structure.StaticMethodDeclaration" flags="ig" index="2YIFZL" />
      <concept id="1070533707846" name="jetbrains.mps.baseLanguage.structure.StaticFieldReference" flags="nn" index="10M0yZ">
        <reference id="1144433057691" name="classifier" index="1PxDUh" />
      </concept>
      <concept id="1070534760951" name="jetbrains.mps.baseLanguage.structure.ArrayType" flags="in" index="10Q1$e">
        <child id="1070534760952" name="componentType" index="10Q1$1" />
      </concept>
      <concept id="1068390468200" name="jetbrains.mps.baseLanguage.structure.FieldDeclaration" flags="ig" index="312cEg">
        <property id="8606350594693632173" name="isTransient" index="eg7rD" />
        <property id="1240249534625" name="isVolatile" index="34CwA1" />
      </concept>
      <concept id="1068390468198" name="jetbrains.mps.baseLanguage.structure.ClassConcept" flags="ig" index="312cEu">
        <property id="1075300953594" name="abstractClass" index="1sVAO0" />
        <property id="1221565133444" name="isFinal" index="1EXbeo" />
      </concept>
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <property id="1176718929932" name="isFinal" index="3TUv4t" />
      </concept>
      <concept id="1092119917967" name="jetbrains.mps.baseLanguage.structure.MulExpression" flags="nn" index="17qRlL" />
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="1068498886292" name="jetbrains.mps.baseLanguage.structure.ParameterDeclaration" flags="ir" index="37vLTG" />
      <concept id="1068498886294" name="jetbrains.mps.baseLanguage.structure.AssignmentExpression" flags="nn" index="37vLTI" />
      <concept id="1225271177708" name="jetbrains.mps.baseLanguage.structure.StringType" flags="in" index="17QB3L" />
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="1068580123132" name="jetbrains.mps.baseLanguage.structure.BaseMethodDeclaration" flags="ng" index="3clF44">
        <child id="1068580123133" name="returnType" index="3clF45" />
        <child id="1068580123134" name="parameter" index="3clF46" />
        <child id="1068580123135" name="body" index="3clF47" />
      </concept>
      <concept id="1068580123165" name="jetbrains.mps.baseLanguage.structure.InstanceMethodDeclaration" flags="ig" index="3clFb_" />
      <concept id="1068580123155" name="jetbrains.mps.baseLanguage.structure.ExpressionStatement" flags="nn" index="3clFbF">
        <child id="1068580123156" name="expression" index="3clFbG" />
      </concept>
      <concept id="1068580123157" name="jetbrains.mps.baseLanguage.structure.Statement" flags="nn" index="3clFbH" />
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068580123137" name="jetbrains.mps.baseLanguage.structure.BooleanConstant" flags="nn" index="3clFbT">
        <property id="1068580123138" name="value" index="3clFbU" />
      </concept>
      <concept id="1068580320020" name="jetbrains.mps.baseLanguage.structure.IntegerConstant" flags="nn" index="3cmrfG">
        <property id="1068580320021" name="value" index="3cmrfH" />
      </concept>
      <concept id="1068581242875" name="jetbrains.mps.baseLanguage.structure.PlusExpression" flags="nn" index="3cpWs3" />
      <concept id="1068581242864" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclarationStatement" flags="nn" index="3cpWs8">
        <child id="1068581242865" name="localVariableDeclaration" index="3cpWs9" />
      </concept>
      <concept id="1068581242863" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclaration" flags="nr" index="3cpWsn" />
      <concept id="1068581517677" name="jetbrains.mps.baseLanguage.structure.VoidType" flags="in" index="3cqZAl" />
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ng" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1212685548494" name="jetbrains.mps.baseLanguage.structure.ClassCreator" flags="nn" index="1pGfFk" />
      <concept id="1107461130800" name="jetbrains.mps.baseLanguage.structure.Classifier" flags="ng" index="3pOWGL">
        <property id="521412098689998745" name="nonStatic" index="2bfB8j" />
        <child id="5375687026011219971" name="member" index="jymVt" unordered="true" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1178549954367" name="jetbrains.mps.baseLanguage.structure.IVisible" flags="ng" index="1B3ioH">
        <child id="1178549979242" name="visibility" index="1B3o_S" />
      </concept>
      <concept id="6329021646629104957" name="jetbrains.mps.baseLanguage.structure.TextCommentPart" flags="nn" index="3SKdUq">
        <property id="6329021646629104958" name="text" index="3SKdUp" />
      </concept>
      <concept id="6329021646629104954" name="jetbrains.mps.baseLanguage.structure.SingleLineComment" flags="nn" index="3SKdUt">
        <child id="6329021646629175155" name="commentPart" index="3SKWNk" />
      </concept>
      <concept id="1146644602865" name="jetbrains.mps.baseLanguage.structure.PublicVisibility" flags="nn" index="3Tm1VV" />
    </language>
    <language id="0688d542-e2a3-492c-a31f-0e921fd6a8fb" name="xjsnark">
      <concept id="7495353643781164522" name="xjsnark.structure.VerifiedWitnessBlock" flags="lg" index="zxlm7" />
      <concept id="7553992366104093706" name="xjsnark.structure.ValueOp" flags="ng" index="2Ds8w2" />
      <concept id="6555837584709755947" name="xjsnark.structure.PreTestBlock" flags="ng" index="3jfauB">
        <child id="6555837584709755948" name="statements" index="3jfauw" />
      </concept>
      <concept id="6555837584709756017" name="xjsnark.structure.PostTestBlock" flags="ng" index="3jfavX">
        <child id="6555837584709756018" name="statements" index="3jfavY" />
      </concept>
      <concept id="4165393367773768613" name="xjsnark.structure.InputBlock" flags="lg" index="3q8xyn">
        <child id="4165393367773770665" name="inputs" index="3q8w2r" />
      </concept>
      <concept id="4165393367774947854" name="xjsnark.structure.JUnsignedIntegerType" flags="ig" index="3qc1$W">
        <property id="4165393367774948449" name="bitwidth" index="3qc1Xj" />
      </concept>
      <concept id="4165393367774804580" name="xjsnark.structure.WitnessBlock" flags="lg" index="3qc$_m" />
      <concept id="4165393367774729195" name="xjsnark.structure.OutputBlock" flags="lg" index="3qdm3p">
        <child id="4165393367774729196" name="outputs" index="3qdm3u" />
      </concept>
      <concept id="7263056763233056571" name="xjsnark.structure.ProgramDefinition" flags="ig" index="1KMFyu" />
      <concept id="4415826925292972403" name="xjsnark.structure.TestBlock" flags="lg" index="1UYk92">
        <property id="6555837584710830772" name="active" index="3j8K$S" />
        <property id="6555837584709755745" name="name" index="3jfa3H" />
        <child id="6555837584709756076" name="postBlock" index="3jfasw" />
        <child id="6555837584709756012" name="preBlock" index="3jfavw" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ng" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="312cEu" id="1SDdPOezspG">
    <property role="TrG5h" value="add" />
    <node concept="2tJIrI" id="1SDdPOezspU" role="jymVt" />
    <node concept="3Tm1VV" id="1SDdPOezspH" role="1B3o_S" />
  </node>
  <node concept="1KMFyu" id="1SDdPOezsq2">
    <property role="IEkAT" value="false" />
    <property role="1EXbeo" value="true" />
    <property role="2bfB8j" value="true" />
    <property role="1sVAO0" value="false" />
    <property role="TrG5h" value="addd" />
    <node concept="3Tm1VV" id="1SDdPOezsq3" role="1B3o_S" />
    <node concept="312cEg" id="1SDdPOezs$f" role="jymVt">
      <property role="34CwA1" value="false" />
      <property role="eg7rD" value="false" />
      <property role="TrG5h" value="a" />
      <property role="3TUv4t" value="false" />
      <node concept="3qc1$W" id="1SDdPOezsye" role="1tU5fm">
        <property role="3qc1Xj" value="64" />
      </node>
      <node concept="3Tm1VV" id="1SDdPOezs_Q" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="1SDdPOezsFI" role="jymVt">
      <property role="34CwA1" value="false" />
      <property role="eg7rD" value="false" />
      <property role="TrG5h" value="b" />
      <property role="3TUv4t" value="false" />
      <node concept="3Tm1VV" id="1SDdPOezsE6" role="1B3o_S" />
      <node concept="3qc1$W" id="1SDdPOezsE4" role="1tU5fm">
        <property role="3qc1Xj" value="64" />
      </node>
    </node>
    <node concept="312cEg" id="1SDdPOeztBa" role="jymVt">
      <property role="34CwA1" value="false" />
      <property role="eg7rD" value="false" />
      <property role="TrG5h" value="c" />
      <property role="3TUv4t" value="false" />
      <node concept="3Tm1VV" id="1SDdPOeztzT" role="1B3o_S" />
      <node concept="3qc1$W" id="1SDdPOeztzR" role="1tU5fm">
        <property role="3qc1Xj" value="64" />
      </node>
    </node>
    <node concept="2tJIrI" id="1SDdPOezsq6" role="jymVt" />
    <node concept="2tJIrI" id="1SDdPOezsq7" role="jymVt" />
    <node concept="2tJIrI" id="1SDdPOezsq8" role="jymVt" />
    <node concept="3q8xyn" id="1SDdPOezsq9" role="jymVt">
      <node concept="37vLTw" id="1SDdPOezsHs" role="3q8w2r">
        <ref role="3cqZAo" node="1SDdPOezs$f" resolve="a" />
      </node>
      <node concept="37vLTw" id="1SDdPOezsK2" role="3q8w2r">
        <ref role="3cqZAo" node="1SDdPOezsFI" resolve="b" />
      </node>
    </node>
    <node concept="3qdm3p" id="1SDdPOezsqa" role="jymVt">
      <node concept="37vLTw" id="1SDdPOeztEx" role="3qdm3u">
        <ref role="3cqZAo" node="1SDdPOeztBa" resolve="c" />
      </node>
    </node>
    <node concept="zxlm7" id="1SDdPOezsqb" role="jymVt" />
    <node concept="3qc$_m" id="1SDdPOezsqc" role="jymVt" />
    <node concept="2tJIrI" id="1SDdPOezsqd" role="jymVt" />
    <node concept="2tJIrI" id="1SDdPOezsqe" role="jymVt" />
    <node concept="3clFb_" id="1SDdPOezsqf" role="jymVt">
      <property role="TrG5h" value="outsource" />
      <node concept="3cqZAl" id="1SDdPOezsqg" role="3clF45" />
      <node concept="3Tm1VV" id="1SDdPOezsqh" role="1B3o_S" />
      <node concept="3clFbS" id="1SDdPOezsqi" role="3clF47">
        <node concept="3SKdUt" id="1SDdPOezsqj" role="3cqZAp">
          <node concept="3SKdUq" id="1SDdPOezsqk" role="3SKWNk">
            <property role="3SKdUp" value="Entry point for the circuit. Input and witness arrays/structs must be instantiated outside this method" />
          </node>
        </node>
        <node concept="3cpWs8" id="1SDdPOezDpq" role="3cqZAp">
          <node concept="3cpWsn" id="1SDdPOezDpt" role="3cpWs9">
            <property role="TrG5h" value="d" />
            <node concept="3qc1$W" id="1SDdPOezDpo" role="1tU5fm">
              <property role="3qc1Xj" value="64" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="1SDdPOezDuq" role="3cqZAp">
          <node concept="37vLTI" id="1SDdPOezDwB" role="3clFbG">
            <node concept="3cpWs3" id="1SDdPOezDyi" role="37vLTx">
              <node concept="37vLTw" id="1SDdPOezDyy" role="3uHU7w">
                <ref role="3cqZAo" node="1SDdPOezsFI" resolve="b" />
              </node>
              <node concept="37vLTw" id="1SDdPOezDx0" role="3uHU7B">
                <ref role="3cqZAo" node="1SDdPOezs$f" resolve="a" />
              </node>
            </node>
            <node concept="37vLTw" id="1SDdPOezDuo" role="37vLTJ">
              <ref role="3cqZAo" node="1SDdPOezDpt" resolve="d" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="1SDdPOeztGk" role="3cqZAp">
          <node concept="37vLTI" id="1SDdPOeztHg" role="3clFbG">
            <node concept="37vLTw" id="1SDdPOeztGi" role="37vLTJ">
              <ref role="3cqZAo" node="1SDdPOeztBa" resolve="c" />
            </node>
            <node concept="17qRlL" id="1SDdPOezDBs" role="37vLTx">
              <node concept="37vLTw" id="1SDdPOezDBG" role="3uHU7w">
                <ref role="3cqZAo" node="1SDdPOezs$f" resolve="a" />
              </node>
              <node concept="37vLTw" id="1SDdPOezDAu" role="3uHU7B">
                <ref role="3cqZAo" node="1SDdPOezDpt" resolve="d" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="2tJIrI" id="1SDdPOezsql" role="jymVt" />
    <node concept="2tJIrI" id="1SDdPOezsqm" role="jymVt" />
    <node concept="1UYk92" id="1SDdPOezsqn" role="jymVt">
      <property role="3j8K$S" value="true" />
      <property role="3jfa3H" value="Sample_Run1" />
      <node concept="3jfauB" id="1SDdPOezsqo" role="3jfavw">
        <node concept="3clFbS" id="1SDdPOezsqp" role="3jfauw">
          <node concept="3clFbF" id="28wpB1HTIQs" role="3cqZAp">
            <node concept="37vLTI" id="28wpB1HTJ01" role="3clFbG">
              <node concept="2ShNRf" id="28wpB1HTJ27" role="37vLTx">
                <node concept="1pGfFk" id="28wpB1HTJjl" role="2ShVmc">
                  <ref role="37wK5l" to="xlxw:~BigInteger.&lt;init&gt;(java.lang.String,int)" resolve="BigInteger" />
                  <node concept="Xl_RD" id="28wpB1HTJkR" role="37wK5m">
                    <property role="Xl_RC" value="7" />
                  </node>
                  <node concept="3cmrfG" id="28wpB1HTJrv" role="37wK5m">
                    <property role="3cmrfH" value="16" />
                  </node>
                </node>
              </node>
              <node concept="2OqwBi" id="28wpB1HTIVt" role="37vLTJ">
                <node concept="37vLTw" id="1SDdPOeztly" role="2Oq$k0">
                  <ref role="3cqZAo" node="1SDdPOezs$f" resolve="a" />
                </node>
                <node concept="2Ds8w2" id="28wpB1HTIWZ" role="2OqNvi" />
              </node>
            </node>
          </node>
          <node concept="3clFbF" id="1SDdPOeztqo" role="3cqZAp">
            <node concept="37vLTI" id="1SDdPOeztqp" role="3clFbG">
              <node concept="2ShNRf" id="1SDdPOeztqq" role="37vLTx">
                <node concept="1pGfFk" id="1SDdPOeztqr" role="2ShVmc">
                  <ref role="37wK5l" to="xlxw:~BigInteger.&lt;init&gt;(java.lang.String,int)" resolve="BigInteger" />
                  <node concept="Xl_RD" id="1SDdPOeztqs" role="37wK5m">
                    <property role="Xl_RC" value="9" />
                  </node>
                  <node concept="3cmrfG" id="1SDdPOeztqt" role="37wK5m">
                    <property role="3cmrfH" value="16" />
                  </node>
                </node>
              </node>
              <node concept="2OqwBi" id="1SDdPOeztqu" role="37vLTJ">
                <node concept="2Ds8w2" id="1SDdPOeztqw" role="2OqNvi" />
                <node concept="37vLTw" id="1SDdPOeztuu" role="2Oq$k0">
                  <ref role="3cqZAo" node="1SDdPOezsFI" resolve="b" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbH" id="1SDdPOeztoP" role="3cqZAp" />
        </node>
      </node>
      <node concept="3jfavX" id="1SDdPOezsqq" role="3jfasw">
        <node concept="3clFbS" id="1SDdPOezsqr" role="3jfavY" />
      </node>
    </node>
    <node concept="2tJIrI" id="1SDdPOezsqs" role="jymVt" />
    <node concept="2tJIrI" id="1SDdPOezsqt" role="jymVt" />
    <node concept="2YIFZL" id="1SDdPOezsqu" role="jymVt">
      <property role="TrG5h" value="main" />
      <node concept="3cqZAl" id="1SDdPOezsqv" role="3clF45" />
      <node concept="3Tm1VV" id="1SDdPOezsqw" role="1B3o_S" />
      <node concept="3clFbS" id="1SDdPOezsqx" role="3clF47">
        <node concept="3SKdUt" id="1SDdPOezsq_" role="3cqZAp">
          <node concept="3SKdUq" id="1SDdPOezsqA" role="3SKWNk">
            <property role="3SKdUp" value="This is the java main method. Its purpose is to make the Progam runnable in the environment" />
          </node>
        </node>
        <node concept="3SKdUt" id="1SDdPOezsqB" role="3cqZAp">
          <node concept="3SKdUq" id="1SDdPOezsqC" role="3SKWNk">
            <property role="3SKdUp" value="This method can be left empty, or used to set Configuration params (see examples)" />
          </node>
        </node>
        <node concept="3clFbF" id="2yCg5YBP0_o" role="3cqZAp">
          <node concept="37vLTI" id="2yCg5YBP0_p" role="3clFbG">
            <node concept="10M0yZ" id="2yCg5YBP0Jm" role="37vLTJ">
              <ref role="3cqZAo" to="85wc:~Config.writeCircuits" resolve="writeCircuits" />
              <ref role="1PxDUh" to="85wc:~Config" resolve="Config" />
            </node>
            <node concept="3clFbT" id="2yCg5YBP0_r" role="37vLTx">
              <property role="3clFbU" value="true" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2yCg5YBP0_s" role="3cqZAp">
          <node concept="37vLTI" id="2yCg5YBP0_t" role="3clFbG">
            <node concept="10M0yZ" id="2yCg5YBP0J4" role="37vLTJ">
              <ref role="1PxDUh" to="85wc:~Config" resolve="Config" />
              <ref role="3cqZAo" to="85wc:~Config.outputFilesPath" resolve="outputFilesPath" />
            </node>
            <node concept="Xl_RD" id="2yCg5YBP0_v" role="37vLTx">
              <property role="Xl_RC" value="/home/wenxuan" />
            </node>
          </node>
        </node>
        <node concept="3clFbH" id="1SDdPOezuiV" role="3cqZAp" />
      </node>
      <node concept="37vLTG" id="1SDdPOezsqy" role="3clF46">
        <property role="TrG5h" value="args" />
        <node concept="10Q1$e" id="1SDdPOezsqz" role="1tU5fm">
          <node concept="17QB3L" id="1SDdPOezsq$" role="10Q1$1" />
        </node>
      </node>
    </node>
  </node>
</model>

