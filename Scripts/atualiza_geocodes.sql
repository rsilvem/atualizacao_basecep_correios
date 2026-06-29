
-- localidades
update  
    cep_new.localidade 
set 
    latitude = lold.latitude, 
    longitude = lold.longitude
from 
    (SELECT 
        *
    FROM 
        cep.localidade
    ) lold
where 
    cep_new.localidade.sigla_estado = lold.sigla_estado and 
    cep_new.localidade.nome = lold.nome;


-- bairros
update 
    cep_new.bairro 
set 
    latitude = bold.latitude, 
    longitude = bold.longitude
from 
    (SELECT 
        *
    FROM 
        cep.bairro
    ) bold
where 
    cep_new.bairro.localidade_id = bold.localidade_id and 
    cep_new.bairro.nome = bold.nome;


-- enderecos
update 
    cep_new.endereco 
set 
    latitude = eold.latitude, 
    longitude = eold.longitude
from 
    (SELECT 
        *
    FROM 
        cep.endereco
    ) eold
where 
    cep_new.endereco.localidade_id = eold.localidade_id and 
    cep_new.endereco.logradouro = eold.logradouro;




