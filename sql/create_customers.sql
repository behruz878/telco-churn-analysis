Select 
	customerID,
	gender,
	try_cast(SeniorCitizen as int) as SeniorCitizen,
	Partner,
	Dependents,
	try_cast(tenure as int) as tenure,
	PhoneService,
	MultipleLines,
	InternetService,
	OnlineSecurity,
	OnlineBackup,
	DeviceProtection,
	TechSupport,
	StreamingTV,
	StreamingMovies,
	Contract,
	PaperlessBilling,
	PaymentMethod,
	try_cast(MonthlyCharges as decimal(12,4)) as MonthlyCharges,
	try_cast(TotalCharges as decimal(12,4)) as TotalCharges,
	Churn
Into customers
From telco_clean