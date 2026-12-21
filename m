Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABD5606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 12:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7t1GHNKH;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ga3hxEin
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E18840595;
	Mon, 21 Dec 2026 12:26:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aWVPEV8O_PAP; Mon, 21 Dec 2026 12:26:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6FFBE40515
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797855993;
	b=Fl48BF1qbzISMCG1qmnpRWuMm/GEbkMQiy+1sSAVJsoYCEzn5I/bj7xEByBIOPk0Zib9
	 33hNyNoHstjdlRonAs0KXcqzQP/7rZHNbqPWdzlSHGxf5WiwAdVjiU49a+t25etqdhXS0
	 MMEduxeQV+pFXG/zsGJPGv1ukbXpApTWiKkIwJPW5VeP5mFnnBtLXtv+Fim6XUChGehTB
	 MlJqVne84gJcA5WaIPPXaj7fgGEbz5ppvpVGMJ8WbGJVhPMWccNl7z0Dg90ThMSe7sc1h
	 Fp/4RdpFqMx0fMtT8XfjGUf0kdu01wlSPch0GP19pgJe3NPI32iZ06ek9WmVvdbYl9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797855993;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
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
	bh=exPfFvilJVonc61j2grLXWMEAhqYl6G3A94lbATzahM=;
	b=Xu32Yb5FYT248qFNGGmC7Kr0jI7v4HPuyd3ZRg89qBrB3mUv4qFqQaH56o0zji4x6IK9
	 THt+qS+v9wPQsQ3PZzRFLrX1xV4QukUsMRV2zIBVtxFtLCWGdF988KngcXW1Zm0Oj2YtA
	 2j53FWvMju31A8UO+XfACPm2HcWxk+DXonLiWJoYWW5/vy6yeIedB0WRwyPq6o5wcy2/a
	 /D5koR5zoAAOVRpO5EFu/JFE+EF9sF5roXz+SSRPeTBmpUp6bf67Iwzwfd8Gs5xLug0Fn
	 nHXFEub7+pZihK0ynZTBSCG3faWF2WrKjtFfIqg5M7+yvIPr9EKNgOh4MCiBQRvjF2Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797855993;
	bh=exPfFvilJVonc61j2grLXWMEAhqYl6G3A94lbATzahM=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7t1GHNKHh0BaMgH48f0BBgf+gwfEQcNjAeQdJHlqPjtsmBmOnk9+u7bRbPKGpBrB9
	 LC07GzVfqd7rjyAuRgVwFB5pggZvora36dZDCLAjXU0x5L5rlcoLkam98x0RPZq9Y4
	 QUFE2byWQFcBctuOGEWfiGBlLc+5w6xC5AeOsDL2gLPyhs5IPAwIW4fuyZ58oRqz/l
	 iNqbS8sAQIBSIPmH5FdOmu8ytaZSYuk+ckfq1mc33Y87e4kxjPDG41ViETeTBTf+gZ
	 y3NTwrjbImrXWgp3wHw+FjvIe7Q/MdI5hnm8ewWEjVLdqyP4KBe+cWTfd4tVkcLg+4
	 1iqNS8tqKrThg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FFBE40515;
	Mon, 21 Dec 2026 12:26:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 377C825C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 12:26:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1D47E80A8A
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 12:26:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NI6nBmXA9A3C for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 12:26:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BBD2380A89
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.6
X-Greylist: delayed 62 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 21 Dec 2026 12:26:30 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Ga3hxEin
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.6;
 helo=mgamail.intel.com; envelope-from=sergey.temerkhanov@intel.com;
 receiver=<UNKNOWN> 
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BBD2380A89
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 12:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797855991; x=1829391991;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=e/yOaeQS8t0MyMBOBS7Se7aT5u/Nmt/0R0yNhytvQrM=;
 b=Ga3hxEinqWtycqdWDLTg3XfXgzC6jsFVRQBmSe2M3J0VY7nDtD4+UEdg
 NIpWaL40Pely5jVC1OVst07/DY8Ok02mhDg1nEKg5/SefXJGUrpVk6U85
 lG4EjcvjR2EWIhLzKeM7MpNFvZGdqWTRQUcmmpBuoACt8cEVmgcUqAgvW
 VPyg8a2hp+PbUFtDh4z/HDioBEyqwHC9l/jMe5Ib9MPsGOd2FGEnLqm95
 BRV2Gw9WjilgqgvxPvNnnEVoftgOxsrWT4G4C+DqEPsm1i7YGbBFFdIXl
 Q4nw9iMDZblt58TiG/3nbo6VZ4263fKLGCSDPtIs40qb8EX3v2QQWypEi g==;
X-CSE-ConnectionGUID: zLLnQ9/kSyyXqrsE3FpmyQ==
X-CSE-MsgGUID: MQH1JJ5nSJS+rEdhsB00Rw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="214710"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="214710"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:25:27 -0800
X-CSE-ConnectionGUID: kdpoJIQlSlqOrQOc4eWNFA==
X-CSE-MsgGUID: kJZVXsGaTlukcVzkV5ES+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19449308"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:25:27 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 04:25:26 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 04:25:26 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.18) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 04:25:25 -0800
Received: from BL1PR11MB5493.namprd11.prod.outlook.com (2603:10b6:208:31f::5)
 by IA3PR11MB9399.namprd11.prod.outlook.com (2603:10b6:208:577::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:25:23 +0000
Received: from BL1PR11MB5493.namprd11.prod.outlook.com
 ([fe80::6fb7:3e29:db28:7eb]) by BL1PR11MB5493.namprd11.prod.outlook.com
 ([fe80::6fb7:3e29:db28:7eb%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:25:23 +0000
From: "Temerkhanov, Sergey" <sergey.temerkhanov@intel.com>
To: Junlin Li <junlin_0118@163.com>, "Lobakin, Aleksander"
 <aleksander.lobakin@intel.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
 <stable@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net] libie: clear FW log state and guard data path on init
 failure
Thread-Topic: [PATCH net] libie: clear FW log state and guard data path on
 init failure
Thread-Index: AQHdkGV9JSl7ASRKMEGM41n7GctSW7dna7Hw
Date: Mon, 21 Dec 2026 12:25:22 +0000
Message-ID: <BL1PR11MB5493B3CD4F09217A406DD49E80592@BL1PR11MB5493.namprd11.prod.outlook.com>
References: <20261220093448.183432-1-junlin_0118@163.com>
In-Reply-To: <20261220093448.183432-1-junlin_0118@163.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5493:EE_|IA3PR11MB9399:EE_
x-ms-office365-filtering-correlation-id: 4d833354-75ae-4b05-51dd-08df5f5d7c35
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|6133799003|3023799007|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003|38070700021;
x-microsoft-antispam-message-info: eQtxML87J4YmqDhTwaTFxIrMaNZzu/JBDIj3dyOe/vwpK00KMfhu+Z8zkRUi3LqAu6q+vQDufFEoByABMfu0GsU2uc66nukANM0s2lq5OVeFy/i3CcajVGxCN9Ptbp10WdmlOsQeMhcStKxTrJM3dTXaUNA479aCGhs9tehc7o6ExC3xotcGagTZzV2lazmR01AR2hXvlvMSMMxkDTgyNo0OXTVqyZ+PhTtYur0tx4Zd3E4YNcgPT95wfThhq66Dv8cCY0uGl+7GMchfdae+pdV2/sK9/N/0HpIkWpcqu1woDaxdIitwcX7Y+cCfgN4PKkgvqwsX30Sli+I5h1/rE1guObxED554WUMfOSdWebSVI7nqktJ+vGDPTxT5nLT/2P/YZOhY3fORCNxjEbAdPS3hgMFJYiLlWKDewRVsDV5xJVQ/+28+gR1cV7hnkmUwMsara7O6mWcerSGTlG+a+mUMoIedJIWTvMi/u/FWLT0ynaV04daeC5csFOxIOatqR794NEnZJ6H9HsCj36RLeWO9mRPUHSKgD/tHs0PxCeqX5tvl0sq4MRGAoJwGwuP5L1Ig4lEvzqdrQIHNO3cq+IJ3X7qU+cY7XY6vrjjhwu/R24OkqysMJiBJk3SYjdO18tZalyVOuVeQYAPgDUA0n736ODeSk/wDud5L30RXFVImNmZR00gcwbtgeYVK9UN0oCzeyBTkzZ8H+zRHc6aApbXR02ObozZUwo5dSFa16g8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR11MB5493.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?9A7SMSdLB4ZkBWQwMHEzb4bId4hFSJXllHbEOk4VMpc0CfAXdnG6jqkY2fw/?=
 =?us-ascii?Q?x0JEQESvQiMCZ1UNZFIBRxW+h5Z7VC8c5CYbYygx4NYzHq//qsD7+Yv/z7WQ?=
 =?us-ascii?Q?b0Vi24YoofNvJcpzwYjvdq8R/CmhumRbsQhyQ2Bd20M8i502gnTKrRJxori1?=
 =?us-ascii?Q?Ioz6lJv3IETXqKC+hC0M6A5zzpLg5s5knC0GTE7SiURdVwbCOVxXIvcCw7UK?=
 =?us-ascii?Q?3AvMrT2VLCswmt1ZbQlFX4KP+CMFIoWI6w3cu8GTIv65nWkMhFWl/UvHW+ce?=
 =?us-ascii?Q?BV72SqCQS1/CuyQkZYHD4oco/R7s9TA5VYDKqLCfNY6rGj2O+ZM4qaLEk+Ua?=
 =?us-ascii?Q?JWwLyd/ZZ40tfbrcF+Zkd2ydLVNklqVVmllVjmKe7tIAtq/rDcJRyKdaSEfo?=
 =?us-ascii?Q?S/49W+4xyRaz7uYf49yvXpaYJHSbqeHlQueHq50y85W5GaE17N65A8ezLImi?=
 =?us-ascii?Q?rDOLhmX4v3Z4/ewJEPHGeAs/qNRQCSRdG/JQ7AtLJMr1f571yqWdwpTGb0LF?=
 =?us-ascii?Q?gfakOuA/vt+KQF03VluoGw//iy6MOdBq74uYaRYrl/Df6Z1aSZzTc8P+ts6m?=
 =?us-ascii?Q?iYo98UNhV1yFoY3Sl+0klL3m9ZL0qHTFRcd/QchkpUtCQ9XnelT32YZnbvDZ?=
 =?us-ascii?Q?Yuw5dOA8VDLmkFR7UUiLeoiLmFIah68mDn7AJRYkbiskLtl1z/33cDiC5ryj?=
 =?us-ascii?Q?zA5eRZBjNQ2Z5IjNwCJUXzhbdYm/J93iHUvRE553aS44hASyTrZdi7FQe9xa?=
 =?us-ascii?Q?x6GpmTIsrpxPZAyUw8cN0bYNTvez4gW6LGfecs4A/aRb9uCkLUpmRIN2r8k3?=
 =?us-ascii?Q?fkKfSQo8euaYkaAWihkt/jN63Mu6DOAmU0ep+Y12S5nh8FROcw2l94n2BgsK?=
 =?us-ascii?Q?pU1m2BTB5q+DswFX03ird6hYk5MNpxmb+2UpFl8Oxns9h4i+x5fPfjX/I86y?=
 =?us-ascii?Q?LF5jiAxBC3wWq5rlNmCHlGkwqvx7BN+Bq2u8L7G79hMLdRE7e40VeXeCjLrE?=
 =?us-ascii?Q?cNTbbrukoCx8pz8HT5xabo1M4lETLrgS9Cs1X824B4dJNmrmCByTyGsULnuo?=
 =?us-ascii?Q?Dy5dPTbjo18+2cxvIblNfniUk6p/uiv11RSkkzSsdW8jP3gFkK21I4+G+frM?=
 =?us-ascii?Q?9TxR+UBGHsucUOImiSK/uU43c7zkMZfD3ef5neivAtDyLFnU0hkjbLaw3Jfw?=
 =?us-ascii?Q?xA/YGCG4adP9TcvRNljLdJImVLAgliS/Shvsw//VKsUTh3t+ZgUSmHmvwrqf?=
 =?us-ascii?Q?DdmSNuGlAE2oqvzU+xa9ZoR0j8w4HQZaIxCul1s8tvMrv9L8ZOycJHXwBRbK?=
 =?us-ascii?Q?vRyCiC3Se2mchIoUgRmB1l6ge51rYVY4Fa0M3kRtNstYz27MLtgnf1mujqaT?=
 =?us-ascii?Q?xcrvzF1OEH2PY7cz2bvDpczXwZkSJTtoG1CbtaDw60+WSLMNiJE0xTmYms4g?=
 =?us-ascii?Q?zT5x2fRbgurvZ2zW8Dv1l6WzmLydY1mYRF+or7uStLejAyM2ef/ubCINehaY?=
 =?us-ascii?Q?8uX4VjmFdzJ3IRU0BYS76SqjOCShhttJHn/TOCDfoV81vIICZ6F9EBzMMRfR?=
 =?us-ascii?Q?R+kICQMZVIVKfQ/IWQnIn5pg/YLJgvtV73ED1UnLlBkyUwweTOTdiaBW5jOe?=
 =?us-ascii?Q?Eok/gVMJh4Oxm18iA3S6T1CH/smdcozU9iVLzhXVq0HZi5hIf21LPLMnkTYJ?=
 =?us-ascii?Q?LhkSDdbUqLM1O3lvsPcPRAMylkfmU+N4eY9wVy298LR3KXVT/xE0gjXrljn6?=
 =?us-ascii?Q?wxda5NWjcbVYVtDqQhJVYURt4u6YNWw=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: jITFFgVrqkIerkcue5Bl0xI9Qja8qDHi/exVxSvYmhUiYf3wDD6VFEgducFg3MImb7lbkImG7lZQTBy1nZgOeAbyY1OvOH8et90NmihoGRbThmnV1gINE5ThSuwiFc1OeOVwlRnLh/VlnIriPECnCx96h83T93D9ImYhlqAXUXbVMtW8mq1cYQvrLReZugr/XhEk8kktQ7vkTaf3jQGM0VX0Vz8cGR3QA8Ys1dXU4pQdgu3d7rrzg9oh4bFsFEW4xenS7jI/0EIfR72Xs8K+kHGgCuOPnTFdxXHh6vJ/FmSKBVnN/I0FsztHq50CY4Vo27QML0w2N8fVYOqk23rnGg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5493.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d833354-75ae-4b05-51dd-08df5f5d7c35
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 12:25:23.0228 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AmcGdBNO6hyCW8XXgrtYzbgyDZqmTtWGG0vBhUn2oe5Ra4V0P96lxfbQryQJ6VT4A/KMI4FIvWun07yf0etWJrpkHAEhkMGQdSQT3KF5fSE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9399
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> -----Original Message-----
> From: Junlin Li <junlin_0118@163.com>
> Sent: Sunday, December 20, 2026 10:35 AM
> To: Lobakin, Aleksander <aleksander.lobakin@intel.com>; Nguyen, Anthony L
> <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>
> Cc: Andrew Lunn <andrew+netdev@lunn.ch>; David S. Miller
> <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>; Jakub
> Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>; intel-wired-
> lan@lists.osuosl.org; netdev@vger.kernel.org; stable@vger.kernel.org; lin=
ux-
> kernel@vger.kernel.org
> Subject: [PATCH net] libie: clear FW log state and guard data path on ini=
t failure
>=20
> In libie_fwlog_init(), if libie_aq_fwlog_get(), the rings allocation, or
> libie_fwlog_alloc_ring_buffs() fails, fwlog->supported remains true.
> When buffer allocation fails, the error path also frees
> fwlog->ring.rings without clearing the pointer or fwlog->ring.size.
>=20
> Both ice_init_hw() and ixgbe_probe() continue after a libie_fwlog_init() =
failure
> and later call libie_fwlog_deinit(). On the buffer-allocation failure pat=
h, deinit
> sees the dangling non-NULL rings pointer and frees it again; on all three=
 failure
> paths, leaving fwlog->supported true also allows deinit to issue FW teard=
own
> commands against an uninitialized instance. In addition,
> libie_get_fwlog_data() indexes fwlog->ring.rings and computes (item + 1) =
&
> (size - 1) without checking that the ring is initialized.
>=20
> Clear fwlog->supported on all three libie_fwlog_init() failure paths, cle=
ar fwlog-
> >ring.rings and fwlog->ring.size after freeing them on the buffer-allocat=
ion
> failure path, and return early in libie_get_fwlog_data() when rings is NU=
LL or
> size is zero.
>=20
> Fixes: 9d3535e71985 ("ice: add ability to read and configure FW log data"=
)
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>
> ---
> Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=3D1).
> Not tested on real Intel hardware; runtime-tested in QEMU (x86_64, KASAN =
+
> lockdep) with a temporary in-module selftest injecting -ENOMEM in
> libie_fwlog_alloc_ring_buffs() and calling libie_fwlog_init(),
> libie_get_fwlog_data(), and libie_fwlog_deinit(): unpatched triggered KAS=
AN
> slab-use-after-free in libie_get_fwlog_data() and a GPF; patched cleared
> supported/rings/size and exited cleanly with zero warnings.
>=20
>  drivers/net/ethernet/intel/libie/fwlog.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/intel/libie/fwlog.c
> b/drivers/net/ethernet/intel/libie/fwlog.c
> index 96bba57c8..48aaa684e 100644
> --- a/drivers/net/ethernet/intel/libie/fwlog.c
> +++ b/drivers/net/ethernet/intel/libie/fwlog.c
> @@ -1032,13 +1032,16 @@ int libie_fwlog_init(struct libie_fwlog *fwlog,
> struct libie_fwlog_api *api)
>=20
>  		/* read the current config from the FW and store it */
>  		status =3D libie_aq_fwlog_get(fwlog, &fwlog->cfg);
> -		if (status)
> +		if (status) {
> +			fwlog->supported =3D false;
>  			return status;
> +		}
>=20
>  		fwlog->ring.rings =3D kzalloc_objs(*fwlog->ring.rings,
>=20
> LIBIE_FWLOG_RING_SIZE_DFLT);
>  		if (!fwlog->ring.rings) {
>  			dev_warn(&fwlog->pdev->dev, "Unable to allocate
> memory for FW log rings\n");
> +			fwlog->supported =3D false;
>  			return -ENOMEM;
>  		}
>=20
> @@ -1050,6 +1053,9 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, str=
uct
> libie_fwlog_api *api)
>  			dev_warn(&fwlog->pdev->dev, "Unable to allocate
> memory for FW log ring data buffers\n");
>  			libie_fwlog_free_ring_buffs(&fwlog->ring);
>  			kfree(fwlog->ring.rings);
> +			fwlog->ring.rings =3D NULL;
> +			fwlog->ring.size =3D 0;
> +			fwlog->supported =3D false;
>  			return status;
>  		}
>=20
> @@ -1111,6 +1117,9 @@ void libie_get_fwlog_data(struct libie_fwlog
> *fwlog, u8 *buf, u16 len)  {
>  	struct libie_fwlog_data *log;
>=20
> +	if (!fwlog->ring.rings || !fwlog->ring.size)
> +		return;
> +
>  	log =3D &fwlog->ring.rings[fwlog->ring.tail];
>=20
>  	memset(log->data, 0, PAGE_SIZE);
> --
> 2.54.0 (Apple Git-157)
>=20
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
>=20

Reviewed-by: Sergey Temerkhanov <sergey.temerkhanov@intel.com>

