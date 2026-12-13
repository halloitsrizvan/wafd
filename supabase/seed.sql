insert into public.contribution_options(slug,name,description,amount_type,fixed_amount_paise,min_amount_paise,max_amount_paise,sort_order) values
('general','General contribution','Choose an amount for general institutional needs.','custom',null,10000,100000000,10),
('sponsor-1','Student sponsorship — one month','Provisional amount; confirm before production.','fixed',350000,null,null,20),
('sponsor-3','Student sponsorship — three months','Provisional amount; confirm before production.','fixed',1050000,null,null,30),
('sponsor-6','Student sponsorship — six months','Provisional amount; confirm before production.','fixed',2100000,null,null,40),
('sponsor-12','Student sponsorship — one year','Provisional amount; confirm before production.','fixed',4200000,null,null,50)
on conflict(slug) do nothing;

