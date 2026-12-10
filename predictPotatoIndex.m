function y = predictPotatoIndex(u)

persistent svmModel classNames

if isempty(svmModel)
    modelPath = ['C:\Users\DELL\Desktop\M2-IISE\S1\' ...
        'FPGA, VHDL ET TRAITEMENT DE SIGNAL NUMERIQUE\' ...
        'plant-leaf-disease-detection\results\models\svm_model.mat'];

    S = load(modelPath, 'svmModel', 'classNames');
    svmModel = S.svmModel;
    classNames = S.classNames;
end

pred = predict(svmModel, double(u(:)'));
idx = find(strcmp(char(pred), classNames), 1);

if isempty(idx)
    y = 0;
else
    y = double(idx);
end

end
