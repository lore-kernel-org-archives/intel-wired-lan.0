Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8DF606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 20:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=GfZuEULU;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f5Jwc3jx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9ED67403E1;
	Tue, 22 Dec 2026 20:28:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pIAuqNBhIVK2; Tue, 22 Dec 2026 20:28:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A2651402DF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797971288;
	b=LE16KieIcMJsv7OufXhctIt2kLcb0EbCnQoxRjDlOUPfiTmWJmKH47ACCHZBYyjbIq/i
	 F3QOdC9BJlCV0M/YZaAVJd7l1IMmNDusbe9vIJfhRwx3BsUclpwJUrr9BWa6HJcrLm6zV
	 LQrdt8sqS0bpmrWsTx0GVP5ggr80vLhFeujjwTnWunqbVZKqUwYcOwMTlkdysJ82vgDYM
	 o6tKpVXpZIi3zx6VEvr3Cn+NgTy0k9Wxif2t36j3KSvcy1Fc4BwivvNqRR9B+aQ6G8ir2
	 k5dXaPNrkxVnlLRAwYbJOvUlWyntPAjK8n+zmsk4Hq6ZATU0aIemJXQET7ROn7jeUTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797971288;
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
	bh=8zPxRXcPEZAcBz7gnLUOy7kSP23SfzRsBqE79W2oeW0=;
	b=dSBGs3Ol0nTPp/gzXDUTJIyLlxfpxk3GceTQBmuYDltcu1j7ZNzbHATkDGo3M3vBsQ/l
	 x7WzLVL1W+EWgkn9a6aF3UODN59fZ3zYoOQbRunaYPPgPDZIs+0mB8hzbu87ZUVy6xfzz
	 qx6NqY5wUbdj3kmZG1dZtFSank+w/znMCe80KVYdw+B70tnM0r8x8M/46HPRJwEOshK0T
	 mwdI9UZOcEQJZsBk9vnJ9SgWrtC1s68eLGVpAXesK2/bQG8fi5WwcED0AZMqG7vOq95wl
	 +qE1ylS83ehsy4HBzfXSpx01tLKpepQzURehnQRNLsMAmAHsYI7OynhSFBOyg/umSbA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797971288;
	bh=8zPxRXcPEZAcBz7gnLUOy7kSP23SfzRsBqE79W2oeW0=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GfZuEULURPAq+NHIpGvShKnJCevyCRKr5NiXY8GrLr7oWJ0qH3wmjzZtYCIdTZw35
	 2l22oPiCKvT4DmUBSlHx9l/4h65x5mre0twWXAw5cxBaCU/iGc4hfReYLsxM9UphS1
	 pGgQHhIfFWI9wT8KFEkiQPjhPru2hOqXBBLL/t9azD0fjtZNZY1WRta4T9mytDh5F2
	 JmUxhiOwekU2F5078ZHut4Ye0tljKlMQDfu18dbUmMBaNPkTeSyCBYexSWppOfYENM
	 2r+o8WpzNHJdOf5Bi/DWIVcTpwf9abmTS1tAQhPDpA16POIRpKLmkgKNVV1L68mxtH
	 2xztrS1JF7ZpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A2651402DF;
	Tue, 22 Dec 2026 20:28:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CB3A5352
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 20:28:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AF9B4400FF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 20:28:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WJUZaxlIEuqR for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 20:28:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8E46A40098
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.10
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.10;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=f5Jwc3jx
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8E46A40098
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 20:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797971285; x=1829507285;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=8zPxRXcPEZAcBz7gnLUOy7kSP23SfzRsBqE79W2oeW0=;
 b=f5Jwc3jxidHHvXwyN8SuaZEUmy+mYRYR2sF1be92IZL6mD0LWn8sCRwf
 yxgBxbwDCo2OM0fmJcGqI7aKJD6wlpoYmMH9mj2bH4mrfuGhHoyS9PCNH
 Rj1xr+7qzUd18YFwjlvB/le+e82bh0TmUV3DiG9sdHNKep9BoLAbIQ/+l
 twE2HHQFSxEztQtPHPMxHWiIHTTkDL30PE5gVHDTWkGVdfjcFcP4sEKMZ
 dba45IgwhRWs5KI9Kbx122T3MZYOJ3ieG6S6jyvhlOfo0geOgHwhfqoC3
 2gZhzJtWATB4Va+cLVsJVjNtN1iAndgZjZFf5X/15Uhb0GmPShSHG90DJ Q==;
X-CSE-ConnectionGUID: WkeX8K03S3S9jj4F5Y8qKw==
X-CSE-MsgGUID: XMNuitSDSauJSABb84HCJg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6970860"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6970860"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 12:28:04 -0800
X-CSE-ConnectionGUID: RVGM7mF0QtmbmVN18LCxCQ==
X-CSE-MsgGUID: 5TA4PCfuQKeQ5Ar8XHhVJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="21076465"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 12:28:04 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 12:28:03 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 12:28:03 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.47) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 12:28:03 -0800
Received: from SA1PR11MB6613.namprd11.prod.outlook.com (2603:10b6:806:254::9)
 by SA0PR11MB4621.namprd11.prod.outlook.com (2603:10b6:806:72::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 20:28:00 +0000
Received: from SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106]) by SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 20:28:00 +0000
From: "Ilichev, Konstantin" <konstantin.ilichev@intel.com>
To: Damien Claisse <d.claisse@criteo.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "michal.swiatkowski@linux.intel.com" <michal.swiatkowski@linux.intel.com>,
 "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, "Keller, Jacob E"
 <jacob.e.keller@intel.com>, "Lobakin, Aleksander"
 <aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, "andrew+netdev@lunn.ch"
 <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
 "edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
 <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Thread-Topic: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Thread-Index: AQHdkWzXrhu+UTzId0WKozGrINt/NLdo67wAgABWBoCAAECgEA==
Date: Tue, 22 Dec 2026 20:28:00 +0000
Message-ID: <SA1PR11MB6613F2B971761C19F5F966838458A@SA1PR11MB6613.namprd11.prod.outlook.com>
References: <SA1PR11MB6613C7CF9D8C33B96A8003478458A@SA1PR11MB6613.namprd11.prod.outlook.com>
 <20261222163425.1504735-1-d.claisse@criteo.com>
In-Reply-To: <20261222163425.1504735-1-d.claisse@criteo.com>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR11MB6613:EE_|SA0PR11MB4621:EE_
x-ms-office365-filtering-correlation-id: 97d6a242-1d4e-460b-d1d3-08df606a129c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|366016|1800799024|23010399003|10067099003|6133799003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261021135927099003|261102123227099003|56012099006|5023799004|38070700021|4143699003|11063799006|22082099003|18002099003;
x-microsoft-antispam-message-info: GYyiCb9fH+EYrHPbZ5b2f1WDjZkaaKM+6YejR/LRpxCTCdUTcyEpz0ccXGfu1jqq7kxq9uau8WmgCsV425NPGz/jpL5HwrmpypDxazfCDsdT/UdewFprYepovgQdwDlWFO4ZGYfeDYXw0FgM6TLWysiZVZnfi61ukBIl0sH5abCanb1QVH519ELsRnqQbr62MjjI9Md0xnJ+IQHEKQAhnxvv3Aiku2H1ZR+DwXx3uLBx9Kta3gXZSF9cUVEP1IzAJRSoUw9E2bbAUBB8GJm8rMLfvmenH9omKyyGTWO3RvB8NvqUaus7/Y0s50TpqYbOx5ZfxKUpzm4Z9WR8I1YP6TGLHVbVcEOJEsbEEGOczWNbamqj3JQR8bw7GDrVUJtmaNjd396u1ld5pxO8KR5QWAcs31mcROI+loE+FZiT3+2snk83PgcVH9gZpYfyeVNMJNpOCjweNgW4LuB9mmI2WmumVou8JadhB25UG4vCg7nEhNJE/e7Ei5DolNaYgnAHHczO46MWFYnFenFisx5E+yW9lpJBVeY8bolXnolYpwBol+so0g6kXDPSuv76ig3o0uFkSz+C1Oa7YWkRTbi4S8UQyMaaayP8bRhXUjKIJIaOGDUcsDkjPTjX2b36yqLuTQAzzGs4ycch1t67GmZf47H85FUCpP1QUFCOAt4sl6LZI2TuuRG7wD0QRVj5XQ6+T/EPkdk+UHwxYAE+VmkwNz5h86O2RCSfPpSJ6V2Zbd0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR11MB6613.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(10067099003)(6133799003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021135927099003)(261102123227099003)(56012099006)(5023799004)(38070700021)(4143699003)(11063799006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bnJxR1A5WUlHVklWYmRzaXpYSlV2cDFqMk1pWEJDTTRBK1d1bDc5emdyWlE3?=
 =?utf-8?B?UkpDQmIvZjF0WVVFdnR6L0ZKL2xDRWMvWFYvYkNZNm5jbzFNT2hZVTNENzRY?=
 =?utf-8?B?MjNWeEJXcVhTV082T1c1aEoxTEFESXZXUlBDMlp3MzB4SkpPckhtRnJmVlBz?=
 =?utf-8?B?WjN2ZHZBK0lwRkVKcmYvZ0RJYzJ3eFRzM25Wb2c5MWhNWkNEbGJpZFpsMlNP?=
 =?utf-8?B?U1N3NzZHdzNCOFFUeVFKZVY2VHhwR0ZuckNmQ3c5SUxkUGp2ampLQUdqa1Y1?=
 =?utf-8?B?R2luQXNISUxmSU14Z08xdWJTL3RoSEt5ZGVsOTFsZXZrSk4rbHpjVk5RS0U0?=
 =?utf-8?B?cXBVNS81aEVtZ2ZpQ2hRM0dDSnIzS05CM1hNaWZHV0xha1FIY1Zua09oS2t0?=
 =?utf-8?B?NmhVT3NwUXlzaWNocjFQWWowaTJSeWp2UEE3Y0hvcGdlWnlxb2VaWGswQWtn?=
 =?utf-8?B?ZW85N09NTVVkd1FPRlJtcWl6c25Ib01ZbnFXVUZpL2ZpV3FUODRjREhMV1lX?=
 =?utf-8?B?UHlnNUxXOHBYMlJmTkl5eDlEZGV3OElGcXhIcFNadm1CZUNIUFFjYW9rcDR5?=
 =?utf-8?B?bHFCR2ZKMWxLaE43ZVdQWjdOcFNOa0QwN0VqWWI2UDZPUlVyMnBUcFk1R0Nr?=
 =?utf-8?B?U1FVaGlrYWJ3MjVocXM0SWhsZ1FwRlkwLzRWK2ROOUdLMTJBTGRrc0RTbkdl?=
 =?utf-8?B?SE54c2VDYzlHY1FoazhQTlllR3ZHZ2UyWXI1QVkveE96MmczcFQrU1FFbGlU?=
 =?utf-8?B?T3BKaUMvdFQ2VmRRcVFzdjg0L1k1Ly9MSkd3NzdaMThpdnRSY2VEM0JHSnBu?=
 =?utf-8?B?MThadXJzL3l5Zm5mQ3E1cnJJV20rM25Sa0JRTmZGenVuTFRyampCSWZXZlM2?=
 =?utf-8?B?SzZoeUJ3UHlNT0JFb0tWeGgzbzRTaXRBbEI2WXAzUDZ4V3VVWHMvMlMvN1Zo?=
 =?utf-8?B?akVmUmVTUldqNVAveWlXNDZ6TkduSk1mbnZ0ZkZldFFQdEJCckZaSGo1S1JR?=
 =?utf-8?B?QWhCS01lYk41RHEva25RM2lRdStSTkk1Y0NMNzh3a1VjRjVwMldmdnFBTWp2?=
 =?utf-8?B?TDZRdThLTXRxdnZQdy9JVzhBKytLbk80QzBmc0RUZUM4azQwTG5qRjM4QWpP?=
 =?utf-8?B?ZTNxcnBwTXE5Nnoyc3B4RStYZWdSSDdtd012YnRhZXVCQnVDZkVUVzNBOGVR?=
 =?utf-8?B?RVBkeStlaVVjdlMra1RBVFhiWWxXUzdnTENJL3pQcnJoNTB3S1NOYkUrd3Ev?=
 =?utf-8?B?UUdmNHlreUpHa0l6ZGs0cGxkWmFlSUt4S21LYnpVYXpUWHAvZGg5MllQbkFJ?=
 =?utf-8?B?UURLd3RyNERRcWk4RzE3NkhWQml2VkhnSmFwUDhQUUxzaExVNUYyNjJwbzd5?=
 =?utf-8?B?bVlmcFVwczhqY3Vua3hDQkM0SWozNUhSWm5aMlR6UEljV2dhbjRlM2l1cDBT?=
 =?utf-8?B?Y1lEbVNUNjlpZ0I1V2JwZXcrb0crY1V2and4ZUF1MFJPOVE4YWVob0IrYjBT?=
 =?utf-8?B?MWVqU1gxaERJOG5BRldXSGppbThlU3VLN0kwd3FtNE9lZHZFOUJzdUFhOW94?=
 =?utf-8?B?U2krZmpGYlN3SnJVTW5JQ0UwcVRhbjNaRStmeEF6SnAzZHlIaEN4bVRLeDUr?=
 =?utf-8?B?KzZqeUx6M1N2QWgrd2l6UmRWSWFicVJOdlBoWlFUMzBESU5YMms3N1cwTTRE?=
 =?utf-8?B?QkNnTTA4bTZINllDMlRhQ2lKTHJOcElYRHlHL09zenR6cklJbitqRW1NanJH?=
 =?utf-8?B?akFyeXprN3ZSeVl5STBVd2FpVmpVZ3RNVkwvVFR5OEpGYnkxbEUwWUVNY2tw?=
 =?utf-8?B?YTRwUGxCa0llNUgwajhLSytEQmlBK0F2UjBmdDgydlZIR1NYbkRmRDZ4MGpF?=
 =?utf-8?B?SDdtL3dEN1NEVDVLR01qUmlCUlczN1BwVHRHL096R28zWUR4ZEJiSEYraGx5?=
 =?utf-8?B?U0NKYUlUdUZYSnVZWGdpYTJXZTY5OTZSVHo3SXp2T0dTWi9LZHRJcDkwQ1B0?=
 =?utf-8?B?SGVhQ0ovTEF3cFdyUUlsRHE5eGZtNi9MVlArQmYxTkloMk40ejdvYW9TZHNI?=
 =?utf-8?B?K29KNi9LZXhSYzFXWktid2k5bFQ3ckowM2JUMDBpMEYzL3A4Z1Y4ZEpsM29I?=
 =?utf-8?B?WVNjQjhyMHRQRXlQa0w5akFWZHY4eGhDZTZBK240Zk9QcW11VmtiVjAyQndp?=
 =?utf-8?B?NmU3bDhCdEQxL2xtemNZSUVmWlEvZDY0TGltZk1tY2ZScXhtSHNhK1pIQnor?=
 =?utf-8?B?RXRFem9udnl4TVJUNHliK0hrRjkxeTRzclVzUFlXOEJxN21MUm4xaXd0Sitv?=
 =?utf-8?B?cWZjb2oxOWd5WXdNd3NMWmdTUkZzYmpQZm53M2NCSTlpZ3hCcnNWUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: f7N7nsb4eOYKPSF+WGUQxWlSnKt482NgZs6Mrfv/Z1hzP/mwo/56FkjAZAeQFXMoQSdvNj2ymuj8Q7mxOiVoOkC51oLzzu8q1J2rro77+Nc42Sb2xQr12tbMzFxdwLwJ0fkwFDFUx3wPl/ZQ9OdmOvH6CgADime8FGzymqiiq+3Ffd0tBZiyydbXxWq3P8sogTCQhAVTBpYHlaQB7lisueVCUuxSb8DE55Au7OvLMv1uxD5Kr3bwMKb2cd0Sa7M1ZtGcSokBxswhEyfMMhd4fmK9ZdseRrGRHDtaTvrr5kFiMiPhNSvb7+1Nreb9Qwfu0Tkwp2+PWcTM9uTkukPf4A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB6613.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97d6a242-1d4e-460b-d1d3-08df606a129c
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 20:28:00.4771 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kZdBBT6xh1c/rs6tY3v5pNtFCkRW4jruIoOqiw1Gs154YPQdp6WdTBjPG2XeX3Nd9DPP2aQaLzwUe5YM4Y855JU7tpOwbzh3fAIwvR5xQ20=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4621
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQo+ID4gT24gYSBzeXN0ZW0gd2hlcmUgdGhlIG5ldyBQRiBtYXhpbXVtIHJlYWNoZXMgdG90YWxf
dmVjdG9ycywgbm8gdmVjdG9ycw0KPiA+IHJlbWFpbiBmb3IgVkZzLCBhbmQgZW5hYmxpbmcgU1It
SU9WIGZhaWxzIHdpdGggLUVOT1NQQy4gVGhlIG9yaWdpbmFsDQo+ID4gY29tbWl0IHNwZWNpZmlj
YWxseSBhaW1lZCB0byBwcmVzZXJ2ZSByZXNvdXJjZXMgZm9yIFNSLUlPViBvbg0KPiA+IGhpZ2gt
Y29yZSBzeXN0ZW1zLg0KPiANCj4gWW91J3JlIHJpZ2h0LCB2MSByZWludHJvZHVjZXMgdGhpcyBp
c3N1ZSBvbiBzeXN0ZW1zIHdpdGggYSBmZXcgaHVuZHJlZCBDUFVzLA0KPiBwbGVhc2UgZHJvcCBp
dC4NCj4gDQo+IEZvciBjb250ZXh0LCBvdXIgaG9zdHMgbW9zdGx5IGRvIG5ldHdvcmtpbmcsIHNv
IHdlJ2QgbGlrZSBhcyBtYW55IGNvcmVzIGFzDQo+IHBvc3NpYmxlIHRvIHByb2Nlc3MgcGFja2V0
cy4gV2l0aCB0aGUgY3VycmVudCBsaW1pdCwgYXQgbW9zdCAxNiBvZiBvdXIgMzIgY29yZXMgY2Fu
DQo+IGhhbmRsZSB0aGUgcXVldWUgaW50ZXJydXB0cyBvZiBhIHBvcnQsIGV2ZW4gaWYgbW9yZSBj
aGFubmVscyBhcmUgcmVxdWVzdGVkIHdpdGgNCj4gZXRodG9vbC4NCj4gDQo+IEZvciB2MiwgSSdk
IGxpa2UgdG8gc3VnZ2VzdCBhIG5ldyBiZWhhdmlvcjogc2l6ZSB0aGUgUEYgbWF4IGZyb20NCj4g
bnVtX29ubGluZV9jcHVzKCkgb25seSBpZiB0aGlzIGxlYXZlcyBhdCBsZWFzdCBoYWxmIG9mIHRo
ZSB2ZWN0b3JzIHRvIFZGcywgYW5kIGtlZXANCj4gdGhlIGN1cnJlbnQgZGVmYXVsdCBvdGhlcndp
c2UuIFNvIG5vdGhpbmcgd291bGQgY2hhbmdlIG9uIGhpZ2gtY29yZSBzeXN0ZW1zOg0KPiANCj4g
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgUEYgbWF4ICAgICAgICB2ZWN0b3JzIHBl
ciBWRg0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB0b2RheSAgICB2MiAgICAgICB0
b2RheSAgICB2Mg0KPiAgICA2NCBDUFVzLCAyIHBvcnRzICAgICAgICAgICAgICAzNiAgIDEzMiAg
ICAgICAgICAgNSAgICAgNQ0KPiAgIDIwMCBDUFVzLCAyIHBvcnRzICAgICAgICAgICAgIDEwNCAg
IDQwNCAgICAgICAgICAgNSAgICAgMw0KPiAgIDUxMiBDUFVzLCAyIHBvcnRzICAgICAgICAgICAg
IDI2MCAgIDI2MCAgICAgICAgICAgNSAgICAgNQ0KPiAgIDUxMiBDUFVzLCA0IHBvcnRzICAgICAg
ICAgICAgIDI2MCAgIDI2MCAgICAgICAgICAgMyAgICAgMw0KPiANCj4gKGNvbXB1dGVkLCB3aXRo
IFJETUEgYW5kIEZsb3cgRGlyZWN0b3IgZW5hYmxlZCwgYW5kIDIwNDggdmVjdG9ycyBhbmQgMjU2
IFZGcw0KPiBwZXIgZGV2aWNlIHNwbGl0IGJldHdlZW4gcG9ydHMsIHNvIDEyOCBWRnMgcGVyIFBG
IHdpdGggMiBwb3J0cywgYWxsIG9mIHRoZW0NCj4gZW5hYmxlZCkNCj4gDQo+IEFsbCBWRnMgdGhh
dCBjYW4gYmUgZW5hYmxlZCB0b2RheSBzdGlsbCBjb3VsZC4gVGhlIGRyYXdiYWNrIGlzIHRoYXQg
anVzdCBiZWxvdyB0aGUNCj4gbGltaXQsIGFzIGluIHRoZSBzZWNvbmQgbGluZSwgZWFjaCBWRiBj
YW4gZ2V0IGZld2VyIHZlY3RvcnMuDQo+IA0KPiA+IENvdWxkIHlvdSB0ZXN0IFNSLUlPViB3aXRo
IHRoaXMgY2hhbmdlIGFuZCBleHBsYWluIGhvdyB0aGUgZml4IGF2b2lkcw0KPiA+IHJlaW50cm9k
dWNpbmcgdGhhdCByZWdyZXNzaW9uPw0KPiANCj4gSSB0ZXN0ZWQgaXQgb24gYSBob3N0IHdpdGgg
MzIgY29yZXMgKDY0IENQVXMpIGFuZCBhIDItcG9ydCBFODEwIE5JQw0KPiAoMTAyNCB2ZWN0b3Jz
IGFuZCAxMjggVkZzIHBlciBQRiwgUkRNQSBkaXNhYmxlZCk6DQo+IA0KPiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICB3aXRob3V0IHBhdGNoICAgIHYyDQo+ICAgcXVldWUg
dmVjdG9ycyBhZnRlciBldGh0b29sIC1MICAgICAgIDE2IChvZiAyOCkgICAgICAgNjQgKG9mIDY0
KQ0KPiAgIHZlY3RvcnMgcGVyIFZGLCB3aXRoIDEyOCBWRnMgICAgICAgICA1ICAgICAgICAgICAg
ICAgIDUNCj4gDQo+IFZGcyB3ZXJlIGVuYWJsZWQgd2l0aCA2NCBjaGFubmVscyBvbiB0aGUgUEYg
Zm9yIHYyLCBhbmQgd2l0aCB0aGUgZGVmYXVsdA0KPiAxNiBjaGFubmVscyB3aXRob3V0IHRoZSBw
YXRjaC4gSSBkb24ndCBoYXZlIGEgaGlnaC1jb3JlIHN5c3RlbSB0byB0ZXN0IHRoZSBvdGhlcg0K
PiBjYXNlLg0KPiANCj4gV2hhdCBkbyB5b3UgdGhpbmsgb2YgdGhpcyBhcHByb2FjaD8gSWYgaXQg
bG9va3MgZ29vZCB0byB5b3UsIEknbGwgc2VuZA0KPiB2MiBhcyBhIHNlcGFyYXRlIHRocmVhZC4N
Cg0KVGhhbmtzIGZvciB0aGUgZXhwbGFuYXRpb24gYW5kIGZvciB0ZXN0aW5nIHRoaXMgd2l0aCBT
Ui1JT1YgZW5hYmxlZC4NCg0KVGhlIHByb3Bvc2VkIGFwcHJvYWNoIGxvb2tzIGxpa2UgYSByZWFz
b25hYmxlIGNvbXByb21pc2UgdG8gbWUuIEl0IGFkZHJlc3NlcyB5b3VyIHF1ZXVlLXZlY3RvciBp
c3N1ZSB3aGlsZSByZXRhaW5pbmcgdGhlIGN1cnJlbnQgZGVmYXVsdCBvbiB0aGUgaGlnaC1jb3Jl
IGNvbmZpZ3VyYXRpb25zIHlvdSBsaXN0ZWQuIFRoZSBwb3NzaWJsZSByZWR1Y3Rpb24gaW4gdmVj
dG9ycyBwZXIgVkYgaXMgd29ydGggbWVudGlvbmluZyBpbiB0aGUgdjIgY29tbWl0IG1lc3NhZ2Us
IGFzIHlvdSBoYXZlIGRvbmUgaGVyZS4NCg0KUGxlYXNlIGdvIGFoZWFkIGFuZCBzZW5kIHYyIGFz
IGEgc2VwYXJhdGUgdGhyZWFkLiBJIGNhbiByZXZpZXcgdGhlIGltcGxlbWVudGF0aW9uIHRoZXJl
Lg0KDQpTaW5jZXJlbHksDQpLb25zdGFudGluDQoNCg==
