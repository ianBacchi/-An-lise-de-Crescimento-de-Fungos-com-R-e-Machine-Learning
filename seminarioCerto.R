install.packages('OpenImageR')
library(OpenImageR) #instalar

#lendo imagem TUDO
tudo=readImage("./dias1/dia_13.png")
imageShow(tudo)
dim(tudo) #linhas x colunas x matrix(R, G, B)
 #cada matriz 720 1280    3

#lendo imagem verde
fundo=readImage('fundo_fungo.png')
imageShow(fundo)

#lendo imagem ruim
ruim=readImage('fungo.png')
imageShow(ruim)

#lendo imagem fundo
semente=readImage('semente.png')
imageShow(semente)

#(R, G, B)
c(fundo[,,1])
length(c(fundo[,,1]))
mfundo=cbind(c(fundo[,,1]),
             c(fundo[,,2]),
             c(fundo[,,3]))

dim(mfundo)

msemente=cbind(c(semente[,,1]),
             c(semente[,,2]),
             c(semente[,,3]))

mruim=cbind(c(ruim[,,1]),
            c(ruim[,,2]),
            c(ruim[,,3]))


dim(mfundo)
dim(msemente)
dim(mruim)


mfundo=mfundo[sample(1:185600,1000),]
mruim=mruim[sample(1:47686,5000),]




#arrumando dados (0=fundo, 1=verde, 2=queimado)
cbind(mfundo,0)
cbind(msemente,1)
cbind(mruim,2)

dados=rbind(cbind(mfundo,0),cbind(msemente,1),cbind(mruim,2))
head(dados)
colnames(dados)=c("R","G","B",'Y')
head(dados)
dim(dados)



library(randomForest)
modelo=randomForest(as.factor(Y)~R+G+B,data=dados)
print(modelo)
importance(modelo)



#predicao imagem tudo
mtudo=cbind(c(tudo[,,1]),
            c(tudo[,,2]),
            c(tudo[,,3]))

head(mtudo)
colnames(mtudo)=c('R',"G","B")
head(mtudo) #(0=fundo, 1=verde, 2=ferrugem)


pred=predict(modelo,newdata = mtudo)
table(pred)
table(as.numeric(pred)) #transforma numero

pred=as.numeric(pred)-1 #voltar ao original
table(pred)



ncol(tudo[,,3]) #quantas colunas original
mpred=matrix(pred,ncol=1280)

imageShow(mpred)

#(0=fundo, 1=verde, 2=queimado)
tudo2=tudo
tudo2[,,1][pred==2]=1
imageShow(tudo2)


tudo2=tudo
tudo2[,,2][pred==1]=1
imageShow(tudo2)

if (!dir.exists(pasta_saida)) dir.create(pasta_saida)

for (arquivo in arquivos_dias) {
  
  # Número do dia extraído do nome do arquivo
  dia = as.numeric(gsub("[^0-9]", "", basename(arquivo)))
  
  # Leitura da imagem do dia
  img = readImage(arquivo)
  
  # Preparação dos dados da imagem
  mimg = cbind(c(img[,,1]), c(img[,,2]), c(img[,,3]))
  colnames(mimg) = c("R", "G", "B")
  
  # Classificação dos pixels
  pred = as.numeric(predict(modelo, newdata = mimg)) - 1
  area_total = length(pred)
  area_fungo = sum(pred == 2)
  percentual_fungo = (area_fungo / area_total) * 100
  
  # Armazena resultados
  resultados = rbind(resultados, data.frame(Dia = dia, Area_Fungo_Pixels = area_fungo, Area_Percentual = percentual_fungo))
  
  # Criação da imagem destacada (fungo em vermelho)
  img_destacada = img
  img_destacada[,,1][pred == 2] = 1  # R
  img_destacada[,,2][pred == 2] = 0  # G
  img_destacada[,,3][pred == 2] = 0  # B
  
  # Salva a imagem destacada
  caminho_saida = file.path(pasta_saida, sprintf("destaque_dia_%02d.png", dia))
  writeImage(img_destacada, caminho_saida)
  
  print(paste("Processado dia", dia, "- Fungo:", area_fungo, "pixels"))
}

# --- 3. Plot da Curva de Crescimento ---

resultados = resultados[order(resultados$Dia), ]
print(resultados)

plot(resultados$Dia, resultados$Area_Percentual, type = "b",
     xlab = "Dia", ylab = "Área de Fungo (%)",
     main = "Crescimento da Colônia de Fungo",
     col = "red", pch = 19, lwd = 2)
grid()

