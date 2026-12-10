Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587FA606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 01:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PYjvodzn;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dydYbPvh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 35EAF82209;
	Thu, 10 Dec 2026 01:30:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p60nRDYKqaB9; Thu, 10 Dec 2026 01:30:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6A25081154
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796866221;
	b=f779BqB4BqUPVfZu2PZNSoainMPkujf4h8tEd1e1rOPVOIwPmb4copqpca+bIiCVcuXL
	 vygfta8rcRWal8OIiUIWayxwz48hZ1rSoy4Zro4QaH506K4u/TD36eWzB/dsVm1UCvxJz
	 hIY2fpASqBzTdnH15zreL+mg+mbk/ZS9oAKJHxhq+xldjmiFI4e8aMzr/ol6UZdLcSRX2
	 nXnGpN29UrtJkWKAuntBlKNienLun8IJrTVnRnsgmlFFdDTsVoxS4R7HAQ5CJyDjUHpwE
	 mf3GDiYC8s/Y91kecii5n3HS4fVRvTYk/t/jZKXxxOIoqq8jxeHXJ2UCaZyHUE0xD7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796866221;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GZn/0aT9dTuJgRzsKXSg4CeJREZI0FoGEP8Ch00AeAs=;
	b=j2Rr1Enfi2QnKWCLbRkYks3/M4CA/KoKOhOvZc/Y253Iap4XY6jF+GhxB8J6onnyPGGK
	 ds1/UbzRXJ2g3S6pyFmxDWFhonG+OM0zmlwgtty35zCb40cnC1iB7CI9esGtPzAwn0Bq6
	 X/XbPr6eK/fS4h8oLA4iPN2dmJFNPhG8/DJqRoPqYKxsFsD0p8jxRa6XVIa/xakEhK4/n
	 ZqeFB75RuUlhvqDTbkvmI1rK2NIZ8jFwJrSDScnraL/YTl/DWHNmo3a+UEGvP0AsVjrHU
	 4YaFWQVQSi5XEqz2WE0QROW2/hMWGyB7aYhPL7LYNso+krneuoXNVdsZJCY7NyZ2gcw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dydYbPvh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796866221;
	bh=GZn/0aT9dTuJgRzsKXSg4CeJREZI0FoGEP8Ch00AeAs=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PYjvodzn6BJiUbMz+YDnp8nASdikobHsG9PLmL/eGm0TCfW6bvm6nrGvtNsHsi2X2
	 niOckM4p7Q78DdYFF+DFR4hgx4tGI71gFUVK3Hh0CAJpCG/2+6fE+ZdSR88koVPldU
	 Cb22G2fILnMZKylp8AuzrapOOuttzajX3GcXdwrynE8udnvbCQC+x7Uk6DW3AhhYih
	 Nsmvd5TFiFtDKlIklqbUJdMd0Y3cutoXnYaQit+9lhD6Eg/V93evniW1RYftCV4syI
	 uBCbVhk0v++S+ixmVp9SpnWHqQcmZUiPAH7sVp+nSzW+ilgg8Ff4e6oQVkz4LJtfEQ
	 IyI4tlxSeZmgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A25081154;
	Thu, 10 Dec 2026 01:30:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CBD15426
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:30:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BD68681226
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:30:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oepquDHl0qrQ for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 01:30:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D7CD380C3B
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.10
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.10;
 helo=mgamail.intel.com; envelope-from=samuel.salin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=dydYbPvh
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D7CD380C3B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796866219; x=1828402219;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=GZn/0aT9dTuJgRzsKXSg4CeJREZI0FoGEP8Ch00AeAs=;
 b=dydYbPvh9O4K2Z8IJAzfJDc5wf/N630ewPSKqWFjOJ4FrPJPMOjIZz1d
 RzvyyDWL+jMBViFaxWlsPJoxU78iZjK8POMnDzNE9408XQuJdWv3eBYsS
 +5IWwYZhIuSlTR6ENjarvMvbZ403u0pHXL/ZGPgujafyW7nxkNhZb/NKX
 /eTjk7Bj81pzTMVXMrDa2/qHsju5uMM9smJ77pfwvBaFXCPM6j2JSu57y
 Ux6q7bYqyB7n9XvuUDP+U675w2hMCpo/cgp8aCvxQ5Q9IzdThhSUMQ3RG
 M5YoACEXfl81p7oeaIMyQ8e64/1vlPRqEea4W2HfH1CpNb/AYyevTV37e g==;
X-CSE-ConnectionGUID: 2mOdrjdQR8SVOUh9ug2hfQ==
X-CSE-MsgGUID: YHtSV/mdSZO4NzBbNTSO3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5750985"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5750985"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:30:12 -0800
X-CSE-ConnectionGUID: bIsIJOAIRCC+H9WUPb73+g==
X-CSE-MsgGUID: StEXgmJ3QO62yvekuZonTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15486017"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:30:12 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:30:11 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 17:30:11 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:30:11 -0800
Received: from IA3PR11MB824491.namprd11.prod.outlook.com
 (2603:10b6:208:626::16) by DS0PR11MB7411.namprd11.prod.outlook.com
 (2603:10b6:8:150::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 01:29:52 +0000
Received: from IA3PR11MB824491.namprd11.prod.outlook.com
 ([fe80::c2b7:5964:96e1:8ffd]) by IA3PR11MB824491.namprd11.prod.outlook.com
 ([fe80::c2b7:5964:96e1:8ffd%7]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 01:29:45 +0000
From: "Salin, Samuel" <samuel.salin@intel.com>
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, "Tantilov, Emil S"
 <emil.s.tantilov@intel.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>
CC: "Burra, Phani R" <phani.r.burra@intel.com>, "Zaremba, Larysa"
 <larysa.zaremba@intel.com>, "Hay, Joshua A" <joshua.a.hay@intel.com>,
 "horms@kernel.org" <horms@kernel.org>, "brianvv@google.com"
 <brianvv@google.com>, "decot@google.com" <decot@google.com>
Subject: RE: [PATCH iwl-net v3 1/2] idpf: fix possible race on remove during a
 reset
Thread-Topic: [PATCH iwl-net v3 1/2] idpf: fix possible race on remove during
 a reset
Thread-Index: AQHda/Ewo//58cjQ90St/nD5X60Ey7cePYKAgDdy1GA=
Date: Thu, 10 Dec 2026 01:29:45 +0000
Message-ID: <IA3PR11MB824491E3EB7F74707BE0CD2F1E9B542@IA3PR11MB824491.namprd11.prod.outlook.com>
References: <20261103235354.1063721-1-emil.s.tantilov@intel.com>
 <20261103235354.1063721-2-emil.s.tantilov@intel.com>
 <CH3PR11MB566895F5A5F05574B7DE1C879CE5682@CH3PR11MB566895.namprd11.prod.outlook.com>
In-Reply-To: <CH3PR11MB566895F5A5F05574B7DE1C879CE5682@CH3PR11MB566895.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB824491:EE_|DS0PR11MB7411:EE_
x-ms-office365-filtering-correlation-id: 87483e3b-492c-4959-f2fb-08df565d12cb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261021123027099003|261022075727099003|261022105027099003|261026140227099003|261102123227099003|261009223327099003|261009221727099003|261009223027099003|261009220027099003|261009221227099003|11063799006|4143699003;
x-microsoft-antispam-message-info: 2RehwPSLv7bzo8+ZfU6YXwYM7/ibY7lbLEU4bxmCJXIB/eERORBATDw+WR2osgdWtd2aIIy4YdxXtBZgwkew9QHLvwLopXcUH2hKbBR3gX+PoAerKCZaU6+4IOf2n+w8edqJn4xYBNuH8828tYfuylK+pA9ZbllGvdkkP3MqAY8XdOMddyp7Bmb3aKQ8c6mGU+6rNfXBj2kebegN9MSpzugygr7aiYd3XsqgLue+uOnQ7fxFw1LP+MhM5Ea0ZY8D33awPcquP7usIh9QK/a8YAQ1BqjYbukdhPCZtRnK9rlTOlJI4zEmbzKrt/Iqv7yOz99iHasYy9nnm/989uH0co+cXnNmfGXMlLF8Pw+ZVJsFqb/lWEn+balnzl0uJsm4V5QJYD9wd501HmokfFd30dwL1IIMD/cF0b5Do/IlkxcLPxs+UeliqVlUz7jyxFV0UnrswOZaujpopsaPt9XCpNh/a6bWy9teibws+Qlsil/euuApeVFuczIVPEUqWhD0rQoPqFO1399InN1WBUyV5ICa7h8y4lpb8oAzD1JDfltyoLhXt8tzueLoM+hTxKVYLrMcr4VQ0sNxglI6v/SrKqZapAQeWacBvh1SWSHJ15dCSjGF2VQiSG6OarWEFq2RY+ujjOoKkdv/c+qltLk9ZZog0wRVU8aath6yEC3ekw8E+AJs2KbJRIiDq9UmPEudlcrq9Pv6FuYgz4Xmbu6wN5aGxG9TeCcBevPrOcnsndk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB824491.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261102123227099003)(261009223327099003)(261009221727099003)(261009223027099003)(261009220027099003)(261009221227099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?9XQohAjAlfKm6uSSq/xh1w3SQliPvwemAp2DIPIhDdukcIGzdPGVtA7aJfxF?=
 =?us-ascii?Q?mwaiO5yLinm9g60w/WJvt0LbFuX/ftEzYD+WlucEqh4343QEkATWq2h0Pvt3?=
 =?us-ascii?Q?GB6aapcG1ZkPNC+GPBcD2FSGTe1fYXuDvT2+nlZDg76imWbwqGSxHhnVSIue?=
 =?us-ascii?Q?yUoCy3DvpRS6DlOKIM+mRtmKD0n8b3pQgFP8ODN/Ozxk4jeNO3raOzwUm+zf?=
 =?us-ascii?Q?pLFLNBK8eFSAurAXkL5jHC5LAU2tMtes4sV8vwFT1eKirrTanhbkhzdPfV2E?=
 =?us-ascii?Q?GzRDFg3xCP5IcetUMgXmlGC1VFHh06VWAhf88f2o3TlRuJvWrngU9ypNu2VJ?=
 =?us-ascii?Q?Z8moHfrPqrNDTgkQU5lynFAXFwnkmoK2Jl3bojPPLONz+l1/l2u2e4auVESS?=
 =?us-ascii?Q?2Ctl7lI487TfhNIXFM5qssicJQTFjCZLLrL+eFn3YkUKC4MRnHCevTgVoS68?=
 =?us-ascii?Q?0KbCSmnyybhOB5PAQQj1L6WlXlwacljDeVtkX4rt1SuT76HXLr9d6H9U/CdW?=
 =?us-ascii?Q?7rpOYnfpzY6a7Gq7Gx8fKqzT1oo1dWfRdyRAUIsvo/1kQ+y/+Zp3J/5CZN6M?=
 =?us-ascii?Q?e9XR8C/42Evy/oHtWgHptDN0V1JkMxGvFlQRbyubtTWoi76ksGbo++jtALdA?=
 =?us-ascii?Q?xJk4asyMBzr6w+otohReKpi15CqAWSO/LuW1Ln+7Ys9341qBzl0RY2cAHwvz?=
 =?us-ascii?Q?q4AJT+U9HK6w0wU9lEWK/MqZaMleuQwBBusH09MyOa+tpvEUFJRERO98blWb?=
 =?us-ascii?Q?jgbw75ExxJ9RXYAoDO/q9TsjbkW6pIwADSYcjjNIj4e4ueFPxOLpAD+GjrmB?=
 =?us-ascii?Q?csCueOTxoHcYGvn6xSsmBaF1MZxv+bPGI4jkR/KuzVz356H2JR/kDUyRPmlT?=
 =?us-ascii?Q?6KvJSZd1p38sMph34cbdpLs7dUC9XYcVKPddGiBrS1p9VEpE2rn2RxQa4Rcu?=
 =?us-ascii?Q?AUQVaGInDIh2jpuzdVApX8NpPaX480nsukdGV+eTYbG9eINpqoJcOrTMZTo+?=
 =?us-ascii?Q?YXqJ3+Qtms8blzrQAtd8Ly08CA/3M9Qh1q1wvPjYgipDqiMcrdhsGcj/kFO4?=
 =?us-ascii?Q?XQ+3O3Ao0j/uSvoqlWiAlLCg/NiHpL1T0Jox/xGeGDkR3qEBF/+1vPiZn8W/?=
 =?us-ascii?Q?oTEPo62NaJDxnpfnbOUdqYQMc15aNDIoIjqvAdaj0Y/IbIPyHoymX9Y0yxpp?=
 =?us-ascii?Q?GzhaFcCRp6x/g506ej8UbrKYKjDrY1iFxXarabeGz0EN+8/QLFF7zr1HJ22n?=
 =?us-ascii?Q?EPm71Gz0u3jpthl6CPnMZBSl3CEBL5ASed2wLsk3S6ESfBf8yj5y8WPcf2a6?=
 =?us-ascii?Q?YjNbPDSwJPI2169eGxS0KLoVX/kz9eTiEeATwlo06Y2Jf6qjxZFSiis2X1Ks?=
 =?us-ascii?Q?tMNbDkBAKQ4O+vcTIhAwViSTuCZRP6QTiXAwinDZ7SxVRZ+sbFLGzIPkaVY6?=
 =?us-ascii?Q?ulC8f1+lzn+8H1/u62v6d92d/LSXZamwiyoVlC7sah7lpcDQA0KtMpbcJ4Mz?=
 =?us-ascii?Q?ZROWVzv8mWdTRELDvkA9ffszTng31FsQHnG9Qjs+rwZ3Sj00MVzkvya0NHrZ?=
 =?us-ascii?Q?BFI8nqUBHoLQkhqaCqASjCWGa9qicIGwvCCimbrFJoApk+rENVt2QDBKt/MR?=
 =?us-ascii?Q?4V6L8tjhk1SEGP9lywterlwsEoKiAHanxbQeePlICE7z0iPNxhSkQBCeeoVI?=
 =?us-ascii?Q?0Mu+S5AbUbqT5+VJF1FtnLYxmA8UOnvsagTYE7ONXM9IFdLTNT5eT2hPKcsB?=
 =?us-ascii?Q?3MS69mdi+A=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ZrmFgmv2R4BZ6ejPjE+dwFdUr26wMIgZcin6zIRSk8cp7gruF1+9CCc2yBqXrwnR3W0D7lpn3oatqO2urnEtjlvWb+PlD7kkkaI+nBBc3X5F+lFEXlJjbhMxxt177kAFVv2xfW67+i5RUfwCofaEAEdWFosk1iw+DSRKgFm74ubIQ5GypRg59ebCWLEoGqELr2VWXXbE0u6Sr08FVgS+sM1YEbRbdO27VSc5XGFmitYA2JBoFT2hBNODGGeY3a9TykYr8YQf5ztGQCMXxXVHrUAU/pj24Ri3VpWIYLLsks73HZ4RGJoYRSw++vjovt5ijqT5R+eShmbrjp3cO7XTPw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB824491.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87483e3b-492c-4959-f2fb-08df565d12cb
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 01:29:45.7158 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oVqc38sgVhPan+Ycu3xQ4tBO3iOumc4xfXtWsstLYozLCPoMbZyeDQ+wDcs9luoeLB1Cx/o9WixYF5CYyfuSLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7411
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> -----Original Message-----
> From: Loktionov, Aleksandr <aleksandr.loktionov@intel.com>
> Sent: Wednesday, November 4, 2026 10:31 AM
> To: Tantilov, Emil S <emil.s.tantilov@intel.com>; intel-wired-
> lan@lists.osuosl.org
> Cc: Burra, Phani R <phani.r.burra@intel.com>; Zaremba, Larysa
> <larysa.zaremba@intel.com>; Hay, Joshua A <joshua.a.hay@intel.com>;
> horms@kernel.org; brianvv@google.com; decot@google.com
> Subject: RE: [PATCH iwl-net v3 1/2] idpf: fix possible race on remove dur=
ing a
> reset
>=20
>=20
>=20
> > -----Original Message-----
> > From: Emil Tantilov <emil.s.tantilov@intel.com>
> > Sent: Wednesday, November 4, 2026 12:54 AM
> > To: intel-wired-lan@lists.osuosl.org
> > Cc: Burra, Phani R <phani.r.burra@intel.com>; Zaremba, Larysa
> > <larysa.zaremba@intel.com>; Hay, Joshua A <joshua.a.hay@intel.com>;
> > horms@kernel.org; brianvv@google.com; decot@google.com
> > Subject: [PATCH iwl-net v3 1/2] idpf: fix possible race on remove
> > during a reset
> >
> > Reset and remove can race, leaving NAPI registered and enabled:
> >
> > modprobe idpf& sleep 1; ip link set eth0 up& rmmod idpf
> >
> >   WARNING: net/core/dev.c:7699 at __netif_napi_del_locked+0x11a/0x130,
> > CPU#30: rmmod/22393
> >   ...
> >   RIP: 0010:__netif_napi_del_locked+0x11a/0x130
> >   ...
> >   Call Trace:
> >   <TASK>
> >   free_netdev+0x110/0x2a0
> >   idpf_vport_dealloc+0x452/0x460 [idpf]
> >   idpf_deinit_task+0x51/0x70 [idpf]
> >   idpf_vc_core_deinit+0x32/0x170 [idpf]
> >   idpf_remove+0x40/0x200 [idpf]
> >   pci_device_remove+0x40/0xa0
> >   device_release_driver_internal+0x1a9/0x210
> >   driver_detach+0x4b/0x90
> >   bus_remove_driver+0x70/0x100
> >   pci_unregister_driver+0x2e/0xb0
> >   __do_sys_delete_module.constprop.0+0x190/0x2e0
> >   do_syscall_64+0xc8/0x6b0
> >   entry_SYSCALL_64_after_hwframe+0x76/0x7e
> >   RIP: 0033:0x7fe628130beb
> >
> > Make sure to call idpf_vport_stop() in idpf_stop(), irrespective of
> > the IDPF_REMOVE_IN_PROG state, to allow a reset racing with remove to
> > tear down NAPI in idpf_detach_and_close(), which runs under RTNL lock.
> >
> > IDPF_VPORT_UP is modified under RTNL as idpf_vport_stop() and
> > idpf_up_complete() either take the lock themselves or are reached from
> > callbacks that do. Move the test inside the RTNL section so the test
> > and the teardown are atomic with respect to a racing close, and assert
> > the lock is held to keep the invariant documented and enforced.
> >
> > Fixes: 2e281e1155fc ("idpf: detach and close netdevs while handling a
> > reset")
> > Signed-off-by: Emil Tantilov <emil.s.tantilov@intel.com>
> > ---
> >  drivers/net/ethernet/intel/idpf/idpf_lib.c | 13 ++++++-------
> >  1 file changed, 6 insertions(+), 7 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> > b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> > index 2130bbef0c17..791ebff98507 100644
> > --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> > +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> > @@ -1005,12 +1005,14 @@ static void idpf_vport_stop(struct idpf_vport
> > *vport, bool rtnl)
> >  	struct idpf_queue_id_reg_info *chunks;
> >  	u32 vport_id =3D vport->vport_id;
> >
> > -	if (!test_bit(IDPF_VPORT_UP, np->state))
> > -		return;
> > -
> >  	if (rtnl)
> >  		rtnl_lock();
> >
> > +	/* IDPF_VPORT_UP should only be changed under RTNL */
> > +	ASSERT_RTNL();
> > +	if (!test_bit(IDPF_VPORT_UP, np->state))
> > +		goto unlock;
> > +
> >  	netif_carrier_off(vport->netdev);
> >  	netif_tx_disable(vport->netdev);
> >
> > @@ -1036,6 +1038,7 @@ static void idpf_vport_stop(struct idpf_vport
> > *vport, bool rtnl)
> >  	idpf_vport_intr_rel(rsrc);
> >  	clear_bit(IDPF_VPORT_UP, np->state);
> >
> > +unlock:
> >  	if (rtnl)
> >  		rtnl_unlock();
> >  }
> > @@ -1052,12 +1055,8 @@ static void idpf_vport_stop(struct idpf_vport
> > *vport, bool rtnl)
> >   */
> >  static int idpf_stop(struct net_device *netdev)  {
> > -	struct idpf_netdev_priv *np =3D netdev_priv(netdev);
> >  	struct idpf_vport *vport;
> >
> > -	if (test_bit(IDPF_REMOVE_IN_PROG, np->adapter->flags))
> > -		return 0;
> > -
> >  	idpf_vport_ctrl_lock(netdev);
> >  	vport =3D idpf_netdev_to_vport(netdev);
> >
> > --
> > 2.37.3
>=20
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

Tested-by: Samuel Salin <Samuel.salin@intel.com>
