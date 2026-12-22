Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A76C606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 16:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=q92XjPGO;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=Hj4oQiZ7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12F7640656;
	Tue, 22 Dec 2026 16:34:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id inLVUh3kYLtL; Tue, 22 Dec 2026 16:34:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 76E5D4050C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797957282;
	b=riYoe5krwS/IkH45ymKGcp78vTfW/CD5YM3L8k1SQiJF0rtxTm1Vnvd6/G6744pLi5kw
	 xo1yND2bp2HDZY/5detEt0mIDQiGaduLgXvtJfjPdAFhFIwBHPd2OxC39adbQfj0pi+Yh
	 h3oooKL6hw7W0Mk05NFem0bwbMl2eoUYcNff3MtwXOXjzMB8SbTbO9FOg2gZe2gc2/icH
	 r39T2EFmGTtxa3GAeU4OENFQg5tQyoaMOjUqhaBtKMPl4205/NRySY0gG2Opp5jVUnixi
	 qcn4g8VQuPbBnlxvOkRzMcibyTVzsaEBjT6EBIuQ/HPQQFTs4WsCbPUzaq7MFo7AvEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:x-mailer:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LMXNUo/YHrDsGBwS5/1E9G82MeEX9NU2WYuM7U0W03k=;
	b=s78vcK+OAkO1e6dYs6X+Iff84WGOFi8fTaOQONO2fVKEvN7k5O8G/pqpy6W24gNqZTAD
	 8az/0FMSsf5nL2W8PXfaKzqh+VYkbiVaxoM9CREZAOxiRM23XkCsw+Um+pLSkMWn9wqPE
	 6HsmuP3MC4WcvINo3ihC2RkNRUPiX/hwZdUkY4OycJNc2Yv6svwhPC/Nv3fXLE8s5Cm/6
	 JH6kFTe3e6tjXyvLSQHIuuCXGCibnNrxTVqu5AeoGZ4ckjmLTqepNGpqsMHPAQulXY9RN
	 OCPiZU/1NDG9RVedLlfVkuj48cAUtXNo/sCyBEA/wPxtzGaQZzQNk1Tv051bUME7O3Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797957282;
	bh=LMXNUo/YHrDsGBwS5/1E9G82MeEX9NU2WYuM7U0W03k=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q92XjPGO0lNL+1TaJ9SaVFSSAPilwZAuk2LKi0npkjwsrTYJ4TZNm4YnMxli3kzcr
	 Ip9MgD1wH4e7p2NC3depNO2LnElDPVbDempcaqn7tYN3p1j4DJQbDhJvtv1M15aNBt
	 H+sZOyt4cd+EdztQguzXvw/zK8kwgp/1jk29Toyks09BkEOqptOouusEASSRyCMUXD
	 WZS3cloz4+xIjlsOHp9PPFGAh422noN2VCCyShMeUBD1zX9ayOiLLBMj2+THl/8+R7
	 m2HhGMmhuIi8PtQFGYKdN8HyIC8XJ9f2k44eOo1PpnhRvMxj8hk2khCmwW/wo67uBz
	 YfNJhGUl8X7JQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76E5D4050C;
	Tue, 22 Dec 2026 16:34:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BC661A6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 16:34:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2D664608D9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 16:34:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w250G6CS0t3v for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 16:34:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 155A4608F3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=52.101.84.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.101.84.11;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=d.claisse@criteo.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256
 header.s=selector2 header.b=Hj4oQiZ7
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010011.outbound.protection.outlook.com [52.101.84.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 155A4608F3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 16:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LMXNUo/YHrDsGBwS5/1E9G82MeEX9NU2WYuM7U0W03k=;
 b=Hj4oQiZ7c2A/xBJaPr/ZAMcHKirzem8cgwAMwJabGUDS7iN2VneduPn7/YRXMhIy0kjxREIA1Xt/KuiX+1qprLorHvrCdugr9FDj0r9FPYKfbyJsvTFQl2jbNgIQetNvEsZ3/+5AKpvJCE0a56kcLLXu2plmFuWEn/d+L+2vUb9K/eUJAoZlN1hC6Y5rzMBEYAHqHURGIbBM2JrYmboRNPBJ4R/3wUpyopKuP1hJj18g8mhZaqsMupVp/BJ3tqCaysWefYAbUGPqpNdbMXZIJWbDh/9L5L/tlWcAl/5WqHW1fDxPme423msf+fnSoVKYrsmapNmpT/1osImWEB5npg==
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com (2603:10a6:102:20d::21)
 by AM0PR04MB12121.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 22 Dec 2026 16:34:34 +0000
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff]) by PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 16:34:34 +0000
From: Damien Claisse <d.claisse@criteo.com>
To: "konstantin.ilichev@intel.com" <konstantin.ilichev@intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
 "przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "michal.swiatkowski@linux.intel.com" <michal.swiatkowski@linux.intel.com>,
 "aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>,
 "jacob.e.keller@intel.com" <jacob.e.keller@intel.com>,
 "aleksander.lobakin@intel.com" <aleksander.lobakin@intel.com>,
 "maciej.fijalkowski@intel.com" <maciej.fijalkowski@intel.com>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
 <davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
 "kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, 
 "stable@vger.kernel.org" <stable@vger.kernel.org>, Damien Claisse
 <d.claisse@criteo.com>
Subject: Re: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Thread-Topic: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Thread-Index: AQHdkWzXrhu+UTzId0WKozGrINt/NLdo67wAgABWBoA=
Date: Tue, 22 Dec 2026 16:34:34 +0000
Message-ID: <20261222163425.1504735-1-d.claisse@criteo.com>
References: <SA1PR11MB6613C7CF9D8C33B96A8003478458A@SA1PR11MB6613.namprd11.prod.outlook.com>
In-Reply-To: <SA1PR11MB6613C7CF9D8C33B96A8003478458A@SA1PR11MB6613.namprd11.prod.outlook.com>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: git-send-email 2.53.0
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
x-ms-traffictypediagnostic: PAXPR04MB8974:EE_|AM0PR04MB12121:EE_
x-ms-publictraffictype: Email
client-request-id: aca5be11-b7b7-4107-bb53-a3f972742b2a
request-id: bdfba491-c041-4dd3-feb0-08df6049763a
x-ms-office365-filtering-correlation-id: bdfba491-c041-4dd3-feb0-08df6049763a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|38070700021|261021135927099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|5023799004|56012099006|11063799006;
x-microsoft-antispam-message-info: IVv4Uvxs2PbcrIKvOGDqtDB3IyPqYv0FEEMVJPDAQhzVU2pbu5+B+iQMElCXy2gn2rKUTBvwHiJxA8D1UZ940PTSZWx+LW+2+Bre4wvpHuFkxKJ/Ea8SBUYKCRPZsbHcJ1+fg8EfBsU5f0NqIcK/xYk9tWvxKMlCNwUTUxp1X05QdHl3XjFj/b1t5JQZekQtWARg+6RYehP5eVUb5xVRARjypcmRdVOh0XjX6+RRoxAfRpYhkSHdCMpkg8fzV9goTIZ/utj45sJukg52kOgbOZwRFJ1eNQ1ZYM9g9ZfjY97U3DFpX8Q3b+yB0IBqn97ia9cCfblwzuKFEJvUjhtV47dO4t9kQJzR4kfGDe6Q4Niz6HVo2JY+q1c+UO3hkaSDE/6gO7mnlUJYAh8Xd5LT4RU74QVaqKh35e4b4eBknyjF/By9Q6sPLZ9v0srEJT5fSnC3tY6lUWvh8FgnELbDhPvM42+B7gMQ8mnpXV9Zgno1jZFWS2ezgQhBgFWCVp+ay2HF4yoqy09cb8SSYR4dBRkb5gD2PxHpTV/pRKNagVVC+OuEJQN9k1u1/BGtHIuDJQUXJ68x5whBWTlErHjPiL5j8Sh8k+gi5kOZRpXLS65uJtnIyeNmnw/gqrzHNxgNVsvTWNICJc2j7VNNDtrfp62Feq/2Qq5XXvhRVFL/1q90IZuJLjxtsu4QBFYgh4eItssn6VSUXGmFqTA+9oP9pjIcxm64lrn4aJyV07GT5Jo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(38070700021)(261021135927099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(5023799004)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZWI5QjM2Tm5GcURBdGJIWkx0aitHY0FrZnFlM0VoYmxlM0V6QVM5enhZY3Na?=
 =?utf-8?B?cmJuM0t3RXhSTEtJY3JxUWY1NWhkb3BMeWVwME9sWlk5Wm5wT0lMWkNHbHV3?=
 =?utf-8?B?UWp0Q3FwY01zRUN2Yldsck9KYWZucnB5TmxrWHBJcFNGOXQrNWNVeFhLZjI0?=
 =?utf-8?B?bGZHR3hxRzRhMjNaY2sxUmNMYzNwdElHME9abHo5bklCS1NNYWt2Rlg0M2dz?=
 =?utf-8?B?OHIrYzNjT2o5d3RIWDdrR01vN21jNVFlMU93OUdWRjJUaUZPS0ZuaUYrcUZU?=
 =?utf-8?B?RzUwOExrS2oremlUb0JrZmZBNUhGOFJxM3I4UHlGTk8ydmtnOEpvcmRPSWtS?=
 =?utf-8?B?bktncDB2b0RPMENEUVM1MmkwczFIdEZvR3dnNlg1bFREc1E0QWptTXIvSW5W?=
 =?utf-8?B?U3hMRWh0VUZCMExITWMvb1VrTy9KaGNuYlhBOGNYTzhRSjVoVjZ5YnI2Z3VE?=
 =?utf-8?B?a215aFozRTA2ZURvMGxqcVlyVWQ3NjdORWJUcktXTVpCeVlEbHhRLzBPTVdS?=
 =?utf-8?B?SE1sNUdVWVVQMGF0U3NzbkE1TW9BZlRhMEVHWkxQVDZldmplNGRxVFFEZEZy?=
 =?utf-8?B?a1dwZkRuMEMwTkhjTjk0NmZVQVR6QXgrenpVTGdUTTJFV29HOWlyVmpsQ09m?=
 =?utf-8?B?U2RqdnFTK1dLRTZjdFVmTUVQUjVSS2xtZXNkeTFXeHU0QXEvMHFyRzhZWWsw?=
 =?utf-8?B?TDNxYTdPV3dhNk83ZmIwMHFKczZvMzJPS0tHRWQvdG1vVGNUS2M5RjdjaWRu?=
 =?utf-8?B?Q2tFNmpqZlNGY3p6UDlNb3VQSjE3NE1WYWZjdmFoak9wN254WGovTGV1UE5h?=
 =?utf-8?B?OVMxS1ZwZXV2UnJrdzdTR0tWUWNtbS92WnYvKzRCTHp3MUxyV3FpY1YvWnM5?=
 =?utf-8?B?S3gyUUpXZEhmazRFaGt5dHpTeStHR0o2SUlRK09lRHhqeCtMTTg1Mkw2U3o1?=
 =?utf-8?B?Vk92SENmRGNYdlk2Y0ljMmE1a1JWUVNoUmo4ME5ZVmtoR2xrT3ZVQVRsUEtW?=
 =?utf-8?B?ZjIrR21XbXlDMHZoWWRWdDZ6KzAzeC9HaGg3Q0ExOXhGVjM2SmdNVlltQzRX?=
 =?utf-8?B?Y1h3MTFBSnZVT3NaS0p2V0JpSVVtcGU4cUowakIwSStJSVRJdGw4NzU0Y01B?=
 =?utf-8?B?eFdsMUxITGFTNEZtU1BTUW1wNmZuU2tBbWlJRGVrR1orRU4yMURjOHJpQy9O?=
 =?utf-8?B?cjdqZHJ6ZmpLNzNYL3lkQ0Z0L0pvQ1R1VWRiYzJtM3ZqbzVjcUF3bFFaM1FY?=
 =?utf-8?B?eGVRNGU5UEl3ZUVIdjlvNEpJTzVDMXZZNUxsSG9vak9iZTJ5WEFPU3g3TG5U?=
 =?utf-8?B?Z3V1RGVoNUV3d3BUZ3phcGtrMXZYKzJqLyszVjlFaFpBOUQ3cXlmWHloUXJ0?=
 =?utf-8?B?Q01sV3RTa2VqbzJtTFlvVHIwQnpPZ2tKYnJaTWJxajdJbUFOdXpicE9NNUVK?=
 =?utf-8?B?UDdNUTFGNjdqQ1VzbmpXazF4b1N5UHJLaEFVbDFuQmRxWEJTL3FkNGNzWGtw?=
 =?utf-8?B?V1FnT0FRanZQWjFIdHRpS2wzWU9BeVVaelFGWTk1ZlNLSkhPWmpGaTBYQ0lB?=
 =?utf-8?B?YmRkcEhqT3kzK2hYWEMvbUtOZ0FLdHpkV3U3ZENQbFJXQzc2VjR4Zi9URDZ2?=
 =?utf-8?B?bmZwa3BUT2dRTWtBMG1NR0xnUVFsK2RtOVdubTZyWGdQaDZiaTFjYTVKL1hC?=
 =?utf-8?B?cDkraEF3QVRWeDBIdXFEZXlRTnI5eitvcFU5M1prV3l0cDV1WDM2Skw3Skxj?=
 =?utf-8?B?SUgrc0Q4Q0t5ZjUzQnhSc2p2NjZoZlNZR0pIcWtFVDdYc2lCU1grMHpzMCtv?=
 =?utf-8?B?dThzUlFZd1poeFdtUnU4MzU5c2NuVTZJdlBWcnJzcE5MbmRZTWh3YkVHVTZZ?=
 =?utf-8?B?cFFFc2R5WmVNWUMzRldvMGJIMm95S3d4czlLUFJ6RFIrNEtyWkNXaG5xMzVl?=
 =?utf-8?B?WkdoUE9TUW1lK29ZT3FqNHo2MzFYcHJmUHVJR3RKTUVDRlFsWkpHM0RmeXJW?=
 =?utf-8?B?UVNmcmQ1bkZpbVRKRzlURC9oUHlEQUtncUZ0K2xNaHJObEkzMDZPMHVuQy9o?=
 =?utf-8?B?WFp6blJnd1FrelFIdmdHeWtid1JQVUlVYnlIR0ExalJuUk1ObWFFV21qbVQz?=
 =?utf-8?B?RlhJa3R5N2FFVEVNYlRNNEFyWFlzQ1BOOUhIWWRrVW9TcForUDBPMkVWL1A2?=
 =?utf-8?B?TlNDd3JtTWROS3BSUW5yeE5uOERWREtXMjFOMWJ6dUhCbGhUaTR2OVhpQmI4?=
 =?utf-8?B?b0lOUkRIZ1JOaUlCTTNHNzZxSWdJV1Nxelord3hzWUFlQUpUZmRkbmIvNERH?=
 =?utf-8?B?TWNVa1RYQkE3ODdkcEQ2L21ldGFjdUVFdWFrQ0NOWlU0Yk1wYW1VQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D054549C3DD7FF47BC67D294E0E80046@eurprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8974.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bdfba491-c041-4dd3-feb0-08df6049763a
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 16:34:34.2169 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rcLtTld3yxLCiojr8DeSJchzVQIFzeOtMKehH2kolm9Ti5RblIiBqI/w6yb2DtRWdlPuvWDcKO4wFSvkW/b0LA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB12121
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgS29uc3RhbnRpbiwKCk9uIFR1ZSwgMjIgRGVjIDIwMjYgYXQgMTE6MzAsIEtvbnN0YW50aW4g
SWxpY2hldiB3cm90ZToKPiBPbiBhIHN5c3RlbSB3aGVyZSB0aGUgbmV3IFBGIG1heGltdW0gcmVh
Y2hlcyB0b3RhbF92ZWN0b3JzLCBubyB2ZWN0b3JzCj4gcmVtYWluIGZvciBWRnMsIGFuZCBlbmFi
bGluZyBTUi1JT1YgZmFpbHMgd2l0aCAtRU5PU1BDLiBUaGUgb3JpZ2luYWwKPiBjb21taXQgc3Bl
Y2lmaWNhbGx5IGFpbWVkIHRvIHByZXNlcnZlIHJlc291cmNlcyBmb3IgU1ItSU9WIG9uIGhpZ2gt
Y29yZQo+IHN5c3RlbXMuCgpZb3UncmUgcmlnaHQsIHYxIHJlaW50cm9kdWNlcyB0aGlzIGlzc3Vl
IG9uIHN5c3RlbXMgd2l0aCBhIGZldyBodW5kcmVkCkNQVXMsIHBsZWFzZSBkcm9wIGl0LgoKRm9y
IGNvbnRleHQsIG91ciBob3N0cyBtb3N0bHkgZG8gbmV0d29ya2luZywgc28gd2UnZCBsaWtlIGFz
IG1hbnkgY29yZXMKYXMgcG9zc2libGUgdG8gcHJvY2VzcyBwYWNrZXRzLiBXaXRoIHRoZSBjdXJy
ZW50IGxpbWl0LCBhdCBtb3N0IDE2IG9mCm91ciAzMiBjb3JlcyBjYW4gaGFuZGxlIHRoZSBxdWV1
ZSBpbnRlcnJ1cHRzIG9mIGEgcG9ydCwgZXZlbiBpZiBtb3JlCmNoYW5uZWxzIGFyZSByZXF1ZXN0
ZWQgd2l0aCBldGh0b29sLgoKRm9yIHYyLCBJJ2QgbGlrZSB0byBzdWdnZXN0IGEgbmV3IGJlaGF2
aW9yOiBzaXplIHRoZSBQRiBtYXggZnJvbQpudW1fb25saW5lX2NwdXMoKSBvbmx5IGlmIHRoaXMg
bGVhdmVzIGF0IGxlYXN0IGhhbGYgb2YgdGhlIHZlY3RvcnMgdG8KVkZzLCBhbmQga2VlcCB0aGUg
Y3VycmVudCBkZWZhdWx0IG90aGVyd2lzZS4gU28gbm90aGluZyB3b3VsZCBjaGFuZ2Ugb24KaGln
aC1jb3JlIHN5c3RlbXM6CgogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBQRiBtYXgg
ICAgICAgIHZlY3RvcnMgcGVyIFZGCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHRvZGF5
ICAgIHYyICAgICAgIHRvZGF5ICAgIHYyCiAgIDY0IENQVXMsIDIgcG9ydHMgICAgICAgICAgICAg
IDM2ICAgMTMyICAgICAgICAgICA1ICAgICA1CiAgMjAwIENQVXMsIDIgcG9ydHMgICAgICAgICAg
ICAgMTA0ICAgNDA0ICAgICAgICAgICA1ICAgICAzCiAgNTEyIENQVXMsIDIgcG9ydHMgICAgICAg
ICAgICAgMjYwICAgMjYwICAgICAgICAgICA1ICAgICA1CiAgNTEyIENQVXMsIDQgcG9ydHMgICAg
ICAgICAgICAgMjYwICAgMjYwICAgICAgICAgICAzICAgICAzCgooY29tcHV0ZWQsIHdpdGggUkRN
QSBhbmQgRmxvdyBEaXJlY3RvciBlbmFibGVkLCBhbmQgMjA0OCB2ZWN0b3JzIGFuZCAyNTYKVkZz
IHBlciBkZXZpY2Ugc3BsaXQgYmV0d2VlbiBwb3J0cywgc28gMTI4IFZGcyBwZXIgUEYgd2l0aCAy
IHBvcnRzLCBhbGwKb2YgdGhlbSBlbmFibGVkKQoKQWxsIFZGcyB0aGF0IGNhbiBiZSBlbmFibGVk
IHRvZGF5IHN0aWxsIGNvdWxkLiBUaGUgZHJhd2JhY2sgaXMgdGhhdCBqdXN0CmJlbG93IHRoZSBs
aW1pdCwgYXMgaW4gdGhlIHNlY29uZCBsaW5lLCBlYWNoIFZGIGNhbiBnZXQgZmV3ZXIgdmVjdG9y
cy4KCj4gQ291bGQgeW91IHRlc3QgU1ItSU9WIHdpdGggdGhpcyBjaGFuZ2UgYW5kIGV4cGxhaW4g
aG93IHRoZSBmaXggYXZvaWRzCj4gcmVpbnRyb2R1Y2luZyB0aGF0IHJlZ3Jlc3Npb24/CgpJIHRl
c3RlZCBpdCBvbiBhIGhvc3Qgd2l0aCAzMiBjb3JlcyAoNjQgQ1BVcykgYW5kIGEgMi1wb3J0IEU4
MTAgTklDCigxMDI0IHZlY3RvcnMgYW5kIDEyOCBWRnMgcGVyIFBGLCBSRE1BIGRpc2FibGVkKToK
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHdpdGhvdXQgcGF0Y2ggICAg
djIKICBxdWV1ZSB2ZWN0b3JzIGFmdGVyIGV0aHRvb2wgLUwgICAgICAgMTYgKG9mIDI4KSAgICAg
ICA2NCAob2YgNjQpCiAgdmVjdG9ycyBwZXIgVkYsIHdpdGggMTI4IFZGcyAgICAgICAgIDUgICAg
ICAgICAgICAgICAgNQoKVkZzIHdlcmUgZW5hYmxlZCB3aXRoIDY0IGNoYW5uZWxzIG9uIHRoZSBQ
RiBmb3IgdjIsIGFuZCB3aXRoIHRoZSBkZWZhdWx0CjE2IGNoYW5uZWxzIHdpdGhvdXQgdGhlIHBh
dGNoLiBJIGRvbid0IGhhdmUgYSBoaWdoLWNvcmUgc3lzdGVtIHRvIHRlc3QKdGhlIG90aGVyIGNh
c2UuCgpXaGF0IGRvIHlvdSB0aGluayBvZiB0aGlzIGFwcHJvYWNoPyBJZiBpdCBsb29rcyBnb29k
IHRvIHlvdSwgSSdsbCBzZW5kCnYyIGFzIGEgc2VwYXJhdGUgdGhyZWFkLgoKVGhhbmtzLApEYW1p
ZW4K
