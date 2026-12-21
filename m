Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C00D606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 17:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=TEBJIP55;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=zLQcaxgq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DFEB6808A9;
	Mon, 21 Dec 2026 17:06:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PnkoNUr5rIcu; Mon, 21 Dec 2026 17:06:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4406A80842
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797872807;
	b=Ernc01I1Y6XPFxSHDa2v5bUgJQ5p87eGBg2f2fO5hHoqwjSqf2MGBY3zbJoGP2UhPxHZ
	 FEnfuVGxPBjyeIES8ttPNV8/ldQjWnTl1NykSuW+1ZnmnUf4ESOwuh/mLz19Pbib/xmNn
	 cCIsXgqw6bFlwuyqlEXEcXJqCFD2eRs93hxZLMDfPykmzPcVcQtuHTcFtGt6snJtTcti5
	 KU8uKNyDxZoOZX+mHSYNGC6NlXYpVsfAbtD/m+w7Xaf/NwmuqU4417wgvRd/RRaPFAAYE
	 ZU5jergcqGC+YD6WMmMzqQkOn0Vyoy3bWJBnN80xiHjJuRmAgoY1W2SiU9H7BEQGycw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797872807;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-mailer:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WuufvidjoSKO52E0P9MZ/Uje+OTEgBA/4ASAP319oLg=;
	b=IYlv6ciR4vbtP9PA7OSCMgksJfxKYtE0cYg7mnHIEywW9FTwJJDIqmjvd55jrNIWo5sg
	 d3otYe7rtkOi5OS72K6JkfJ6TS17gGNEyLcgdQR1dCDCk8GtR2fMY7cSXwjtvmgFhH0H8
	 0cQhdTnYl5uSL3fzfldHrgrSG31Hdh8TtQ7tV8Q/1WADCX5sibRsyzhvSfWL/KPRaIF8R
	 ND6ec5ZJb4vtZG4uQUrFAr1rPuNS+hDjbIi+gWrOva4R9yjYnHV7tv5Odx0sEPPqOJijR
	 8AwWxT4BrBO1UndJ4kLN+E+m9+csfydWVkUZldy6TN+zZ1XBwYHjp36JBdN3d0k1/bw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797872807;
	bh=WuufvidjoSKO52E0P9MZ/Uje+OTEgBA/4ASAP319oLg=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TEBJIP55pbFI1I0Qnx3NirNg3uYGemmWxAU8WF62ByY/kLtk+u2cPx2CR5JYeJupx
	 xBLQjJenoy2C/MUwrf03NL9fn1/GV2qVuk2ZTai08Dr8objNmgiJ/syePeedWe2BFr
	 c7cRoHlJJ0nTbBru+MIV1dsh4Av+FXIJrjayxSQ12b0cb9wP7mxwvBLGdqgTRJERo9
	 a+ArGUsDyr4v4jCgJglKSMfP5VmL+c1GwKccSyNdK3SxJJ89eHDmBDqdAV9OF5Ohpe
	 VePXYGAdqP97tb99evie3t2lyAHJT27jXJrBttWF2A7JIoec5lGZMDkJYkb+nUPGgg
	 BcKNhtAqzt5RQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4406A80842;
	Mon, 21 Dec 2026 17:06:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B28E8F3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 17:01:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9382C40145
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 17:01:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8sCjo3g7xXef for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 17:01:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 60E134008E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=40.107.162.36
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=40.107.162.36;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=d.claisse@criteo.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256
 header.s=selector2 header.b=zLQcaxgq
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazon11013036.outbound.protection.outlook.com
 [40.107.162.36])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 60E134008E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 17:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WuufvidjoSKO52E0P9MZ/Uje+OTEgBA/4ASAP319oLg=;
 b=zLQcaxgqc5zPhcAFo2mRkK2DFdQP8LiJniGOYcUUJ6HIUDxAPm36O9NBEhg3Ph6oDpWlhYBIGaqBImBSEg+kw8Quj3Y5WdvHTXz2L4eKim4tmuS1QcGHPCHZAI4VFBXGgbH9pZmaca578lVSMG44m4m0v7jrdHbT0E7qoy3IuwwI0vUt1yKEWk2Vw6bZ5T3it8sC9dE2bF1oNzQellT628foouNRqS4cLPF9EFsGnXnqamSPsKdCtIWF8fa/MFFJT5KVVgnYw90knlhD2xcwvDzaePAooZuYWewSeqCJllL+RqQnPre1jbOAk4AqKAc0Sgc4H7NInt8SMYnLxSk0dA==
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com (2603:10a6:102:20d::21)
 by PAXPR04MB8444.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 17:00:55 +0000
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff]) by PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 17:00:55 +0000
From: Damien Claisse <d.claisse@criteo.com>
To: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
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
 Damien Claisse <d.claisse@criteo.com>, "stable@vger.kernel.org"
 <stable@vger.kernel.org>
Subject: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue count
Thread-Topic: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Thread-Index: AQHdkWzXrhu+UTzId0WKozGrINt/NA==
Date: Mon, 21 Dec 2026 17:00:55 +0000
Message-ID: <20261221170052.1434785-1-d.claisse@criteo.com>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: git-send-email 2.53.0
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
x-ms-traffictypediagnostic: PAXPR04MB8974:EE_|PAXPR04MB8444:EE_
x-ms-publictraffictype: Email
client-request-id: 02b1930c-b716-493e-8e7e-9a212e9c4e0c
request-id: 7e29115b-fbea-4301-cabc-08df5f83fa3e
x-ms-office365-filtering-correlation-id: 7e29115b-fbea-4301-cabc-08df5f83fa3e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|261026140227099003|10067099003|261026121527099003|261028144727099003|261021123027099003|261021135927099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|38070700021|56012099006|11063799006;
x-microsoft-antispam-message-info: 93/E38WPeQc/ZiNxgxtTBt7zpNrneNOI79PVWJfW21nvaTC2XbgdJAwz5+mHbsdXLNZS+YjhMMcWz7NaTsJJITN7eU7/tFmvAp6SigG5pUQA/jtl/52N7cHLq/p+UWRJSKIZ5mHThWh3D9sttGZxUtaTTebK/4TGp53Y+PbNnL3dl8YrekKU++FFsSz77bGxSsx0NhW29A6D+lBOdQu+fZ1fIYaUR+Uv2J7zULLZYhIasiw9/NUG11cOCv48BSvNoBEqOXTGHFwkm0DfIRImUZR45iAp2MfieBOCZ6moJw13/EI2g3NGrWxQtD7VZaolTtnnxhxguUKExtWrFyOQ50CQJuyry/UvpOy0qVq3m/ZmtKpJnoeBT1IBHjxna4rjMVxK8T8I1WOFoCx3lXDYRb4X0VlvAt2E7LuLDDpGAWOGTUhSea3eP03jdBkpZmV7utRlRQcbJ9UWPoZn3CD8T8Ck8UyX7DGBi2kR0XV2xVs7TMd5FigxGSLel3naLkEiMDcEro3oGgR+0L83XSHjfYyjrFMpi1+eVP7gNXZziWlTXb1bAfZF37aKboJ1aRaIGCTLyNg+kGei7s2MTaUBsISlXzNHYJji0pL8A00xK28bjEgsGgaqPjVxXmhqgCaN8AGNEytl6QqNPU5B95TwD2ZAkwDFYyiA5MxmeYPIV9+86CuPib85lOomDdYUd0XqqSyeNexYywiUbcYpelVLD6WGOzkB14yrMXe/nqYu7Zw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(261026140227099003)(10067099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021135927099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(38070700021)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RUFXa0FnTmM5L001alMrUW1IQkVnWHhiSktLYjlLWFBTekxJQXVBR2szV3g3?=
 =?utf-8?B?MWxsOTdJaG1BR3dzNUxjMWE5WlAvMTVKdldHWWQzVlg2QTh2MWcvMW9VdUFa?=
 =?utf-8?B?VkxEWDhkVy9KaU5SU3V1T0xmK3o1Z1lOclhOQzVMSEFaNnFkNjFQUko3aFpH?=
 =?utf-8?B?RzVPeFZQeHNPUkplVEZWL1VFK3lBY1o3NFhOWUtuY01UTVQ4bmdydkVvemgy?=
 =?utf-8?B?cnhhMnozRXpPZVNyRHpVVkZDUzc1SlJJSVVvVzFwU3NQOVhQNktIekFmVWox?=
 =?utf-8?B?R1VUdHFmNUNIbGxUbFVFL3NaYldWbHRVbjJSY3NPb0hvZko2amZXelJRa1hu?=
 =?utf-8?B?OWVISWlpNHBzb1pLd0dKb2ZNMUt6bWErdEFBQzl5QlkzZjFoU0prYTJPbkpM?=
 =?utf-8?B?aHY2bWpqZm9yWUVhdnFMMTZ5aitNamlSYmRGcldNWXNoc0VhRjM1UTlEL1pM?=
 =?utf-8?B?NmpsUWVjSkY2YkYwVE9pRVI1WURTNkNzeWhHWTh1cDRZSkd0OFJMc2d2bWYy?=
 =?utf-8?B?ejcvYmtTdnlaQUs3RDVyajdoTjBKWEhZdEFEeHdsRDd1WUJHMFlDNGRVY1Nz?=
 =?utf-8?B?ZUFwM3dEQ1pBQjBVWUtCNk92Rmp1VThwa1ltUk5qOVVhU1RSeWc2bHp3aXYr?=
 =?utf-8?B?YUhVY2VtZ3ZWaFV5WVE2cDM3eUFoem4zZnhPOG0xZ3VrczRLWFZlMXArSVQw?=
 =?utf-8?B?Um1KWUpaT0NiN3pFVWl3bi9sSkNXRXcrbFcrRmdaRmgxSFA3eFFmdFBZa0Nw?=
 =?utf-8?B?bEhmd21IU2I2Vmt4dTZCZkJWai8xM2k0Vkc5ajZ0MVpxemdmL2FOYlFRTTFa?=
 =?utf-8?B?RG9HMUc5R0RiWkk0S0pUUDNpVDVzVUc3L0F0S1M3Q21JeWc1MjhFdTY3UmZR?=
 =?utf-8?B?L0VJNjJEZWMwQ2o3Qmo4RGhxSysxREFVcVJEZVVPVkRiQ2hLUEdwbHIwMVYv?=
 =?utf-8?B?TjdWcTJsOUpjam9FRzlaSUR0VVpJbzd2Qy9MU0kzVTNhbU1pYWhGditDUmtJ?=
 =?utf-8?B?NU5tNHROaC8vRjJwRE0yUHZXOEl5MDFpamlhQ3did092dzFEWThJdGFhWGpX?=
 =?utf-8?B?QmZ0MUpibERBYmVMM1VQTjYyVnQ3anBlUHRhQnhKYTBXMjY1K1FtdDhPUytN?=
 =?utf-8?B?bzl5NGFQR3V6T25CSSs0WHR6YVkrRGhJdVlvQXJ0TWNkWDMzRXAyUHhid2Y2?=
 =?utf-8?B?T0g0c3BxRDA0d2xmNEU0REVIWjhQVlJVSFVIT0U1dExZNk0rNGJYQ3RZYjBz?=
 =?utf-8?B?RmtzY0hmTnNia3B1SkVxZFg2SnNObXl6Z1czMElNM1hMczRPTzhWYmIwaUNz?=
 =?utf-8?B?U1l5ZmNUL1V6ek01emY3dlg3cWd4M3o2NkJmczFLQkhld2gvblFwa1Y4SmYr?=
 =?utf-8?B?K2pFYWRsQVI1amVyb291K0NYdEQwRmNpQkVjdzIydTNnSGE5cnVMT2xkY1Ar?=
 =?utf-8?B?ZDg0dWhtN1lUR3dQMGNhbzEzdExQK25TOWZYN1djTjhqNmxnODBqZ1hOd2pw?=
 =?utf-8?B?cDBMcGVBdGtrRWJlV1ZSMkdueFJQdkFWMDZiaFRhSFhUWGlNNHRUMmFEWUM2?=
 =?utf-8?B?NXAyKzJsQ0o1Zkx3T3BFK3B4eWVxL01PSVlweDhrM0wwTmhTNWU4Q05nek82?=
 =?utf-8?B?N1BVQWZaTmZGK3FsMlAvcURHdkZVYXNGMkt3M1RkUm5ocGdpaXdxaGJsWHB6?=
 =?utf-8?B?WUlXRVIxREk0VTFRM2hPYUJzVXFNZWtZaDBpMUd0R3JLandPU3NSRHBUVlNT?=
 =?utf-8?B?emVoeHpsNUlXV0krQkVQc1MyNU5VQzRCa1Izamw5MFIzVjVtQ3hPWndtakRa?=
 =?utf-8?B?VlE5UkpSKy9HeGYrajB5U3FJN2toeHVNbTJ5UzZGNzdJUkdWRHBITmZkYy90?=
 =?utf-8?B?aDhZWXJaWkhJNm90R1VITzMxcHNzYmUyQStDeW5IVWZkUjdNNG1BVjZEeGFl?=
 =?utf-8?B?b2FrNWN3VUNobFhhUkE1TFdiam9uVlgyYTRoVUJHNDUrMmo5UDA5amZxREpN?=
 =?utf-8?B?Qi81MElvaEJHcE9zQmw4ZHI1Y2x3ZXdiOHdoaWNSUWM3a0k3VzdPSStESnRz?=
 =?utf-8?B?MHdLNXhNQmEwdUQ4VWk3aW4xSmM3cm1JeVBxVjVJZWZrUGgxNHY0dm5iQmVz?=
 =?utf-8?B?a09MQ1lOZEc3T1Z3WFlvK05VVnEzNnZ2ajFwN2h3ZjU2RDN3M2s0WnUvSDVN?=
 =?utf-8?B?ZDZiSzU1Y1ppb0xvSlhvSVNzeEMwUkMxa3pGZVE0K1RxaVRNaXlMWGR3SXdY?=
 =?utf-8?B?ZWNyUVdyRjlhM1VYOFhjbFZGVlcvcU5NZExQcjFEZHJiYWJIdkVrOWJLNWFE?=
 =?utf-8?Q?pnSxi/C2UhiByGQGsD?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <659BDB801B5A824FBDF1E4BF98A0B229@eurprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8974.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e29115b-fbea-4301-cabc-08df5f83fa3e
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 17:00:55.3289 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UdJFqoZz7+S/Nq6EAvxldV77hf3awAByDBZnpcxj/eZKA8Yo9PeKBddy80RiKlMFWS30Sr+HCR2Uh5ZY8dRtIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8444
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:06:46 +0000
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q29tbWl0IGVlMTNhYTFhMmM1YSAoImljZTogdXNlIG5ldGlmX2dldF9udW1fZGVmYXVsdF9yc3Nf
cXVldWVzKCkiKQpsb3dlcmVkIHRoZSBkZWZhdWx0IG51bWJlciBvZiBxdWV1ZXMgdG8KbmV0aWZf
Z2V0X251bV9kZWZhdWx0X3Jzc19xdWV1ZXMoKSwgaS5lLiBoYWxmIHRoZSBudW1iZXIgb2YgcGh5
c2ljYWwKY29yZXMuIEl0cyBjaGFuZ2Vsb2cgc3RhdGVzIHRoYXQgZXRodG9vbCBjYW4gc3RpbGwg
cmFpc2UgdGhlIG51bWJlciBvZgpxdWV1ZXMgdXAgdG8gbnVtX29ubGluZV9jcHVzKCkuCgpIb3dl
dmVyLCB0aGF0IGNvbW1pdCBhbHNvIGNoYW5nZWQgaWNlX2dldF9kZWZhdWx0X21zaXhfYW1vdW50
KCksIHdoaWNoCmRvZXMgbm90IGNvbXB1dGUgYSBkZWZhdWx0IGJ1dCBwZi0+bXNpeC5tYXg6IHRo
ZSBzaXplIG9mIHRoZSBQRiBpcnEKdHJhY2tlciwgZnJvbSB3aGljaCB0aGUgbmV0ZGV2IHF1ZXVl
IHZlY3RvcnMsIHRoZSBvdGhlciBQRiBpbnRlcnJ1cHRzCmFuZCB0aGUgUkRNQSB2ZWN0b3JzIGFy
ZSBhbGwgYWxsb2NhdGVkLiBUaGlzIGNhdXNlZCB0d28gcmVncmVzc2lvbnM6CgotIGV0aHRvb2wg
LUwgc3RpbGwgYWNjZXB0cyB1cCB0byBudW1fb25saW5lX2NwdXMoKSBjaGFubmVscywgYnV0CiAg
aWNlX3ZzaV9hbGxvY19xX3ZlY3RvcnMoKSBydW5zIG91dCBvZiB0cmFja2VyIGVudHJpZXMgYW5k
IHNpbGVudGx5CiAgc2hyaW5rcyBudW1fcV92ZWN0b3JzLCBsb2dnaW5nIG9ubHkgYXQgaW5mbyBs
ZXZlbC4gU2V2ZXJhbCBxdWV1ZQogIHBhaXJzIHRoZW4gc2hhcmUgb25lIGludGVycnVwdC4gT24g
YSAzMi1jb3JlLzY0LXRocmVhZCBob3N0LCBvbmx5CiAgMTYgcXVldWUgdmVjdG9ycyBhcmUgYWxs
b2NhdGVkIGFmdGVyICJldGh0b29sIC1MIDxkZXY+IGNvbWJpbmVkIDI4Ii4KCi0gaXJkbWEgcmVx
dWVzdHMgbnVtX29ubGluZV9jcHVzKCkgKyAxIHZlY3RvcnMgYW5kIGtlZXBzIHdoYXRldmVyIGl0
CiAgZ2V0cywgc28gaXRzIGJ1ZGdldCBkcm9wcGVkIGZyb20gYWJvdXQgbnVtX29ubGluZV9jcHVz
KCkgKyAxIHRvIGFib3V0CiAgbmV0aWZfZ2V0X251bV9kZWZhdWx0X3Jzc19xdWV1ZXMoKSArIDEg
dmVjdG9ycywgYW5kIHdpdGggaXQgdGhlCiAgbnVtYmVyIG9mIFJETUEgY29tcGxldGlvbiBldmVu
dCBxdWV1ZXMuCgpDb21taXQgYzdmY2QyNjllMWUwICgiaWNlOiBzZXQgbWF4IHF1ZXVlcyBpbiBh
bGxvY19ldGhlcmRldl9tcXMoKSIpCmFscmVhZHkgZml4ZWQgYSBzaW1pbGFyIGRlZmVjdCBmcm9t
IHRoZSBzYW1lIGNvbW1pdDogdGhlIG5ldGRldiB3YXMKYWxsb2NhdGVkIHdpdGggdGhlIGRlZmF1
bHQgbnVtYmVyIG9mIHF1ZXVlcyBpbnN0ZWFkIG9mIHRoZSBtYXhpbXVtLAphbmQgcmFpc2luZyB0
aGUgbnVtYmVyIG9mIGNoYW5uZWxzIHdpdGggZXRodG9vbCAtTCBjcmFzaGVkLgoKU2l6ZSBwZi0+
bXNpeC5tYXggZnJvbSBudW1fb25saW5lX2NwdXMoKSBhZ2Fpbi4gVGhlIGRlZmF1bHQgbnVtYmVy
IG9mCnF1ZXVlcyBpcyB1bmNoYW5nZWQuIFdpdGggZHluYW1pYyBNU0ktWCBhbGxvY2F0aW9uLCBv
bmx5IHBmLT5tc2l4Lm1pbgp2ZWN0b3JzIGFyZSBhbGxvY2F0ZWQgYXQgcHJvYmUgYW5kIHRoZSBv
dGhlcnMgb25seSB3aGVuIHF1ZXVlcyBhcmUKYWRkZWQuIFdpdGhvdXQgaXQsIHBmLT5tc2l4Lm1h
eCB2ZWN0b3JzIGFyZSBhbGxvY2F0ZWQgYXQgcHJvYmUsIGFzCnRoZXkgd2VyZSBiZWZvcmUgdGhh
dCBjaGFuZ2UuCgpBbHNvIHJlbmFtZSBpY2VfZ2V0X2RlZmF1bHRfbXNpeF9hbW91bnQoKSB0byBp
Y2VfZ2V0X21heF9tc2l4X2Ftb3VudCgpCmZvciBjbGFyaXR5LCBhcyBpdCBpcyBvbmx5IHVzZWQg
dG8gY29tcHV0ZSBwZi0+bXNpeC5tYXguCgpUaGUgcXVldWUgdmVjdG9yIGlzc3VlIHdhcyBmb3Vu
ZCBvbiBhIG1hY2hpbmUgaW4gcmVhbCB1c2U6IHdpdGggMjgKcXVldWVzLCB3ZSBvYnNlcnZlZCBv
bmx5IDE2IElSUSB2ZWN0b3JzLCBhbmQgdGhlIGtlcm5lbCBsb2dnZWQ6CgogIGljZSAwMDAwOjQ1
OjAwLjA6IEZhaWxlZCB0byBhbGxvY2F0ZSAyOCBxX3ZlY3RvcnMgZm9yIFZTSSA2LCBuZXcgdmFs
dWUgMTYKClRoZSBSRE1BIGltcGFjdCB3YXMgZm91bmQgYnkgY29kZSBpbnNwZWN0aW9uIG9ubHku
IFRoZSBmaXggaGFzIGJlZW4KdGVzdGVkIG9uIGFuIEU4MTAgTklDOiAyOCBJUlEgdmVjdG9ycyBh
cmUgYWxsb2NhdGVkIGFuZCB0aGUgbWVzc2FnZQphYm92ZSBpcyBubyBsb25nZXIgbG9nZ2VkLgoK
Rml4ZXM6IGVlMTNhYTFhMmM1YSAoImljZTogdXNlIG5ldGlmX2dldF9udW1fZGVmYXVsdF9yc3Nf
cXVldWVzKCkiKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpTaWduZWQtb2ZmLWJ5OiBEYW1p
ZW4gQ2xhaXNzZSA8ZC5jbGFpc3NlQGNyaXRlby5jb20+Ci0tLQogZHJpdmVycy9uZXQvZXRoZXJu
ZXQvaW50ZWwvaWNlL2ljZV9pcnEuYyB8IDggKysrKy0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA0IGlu
c2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRo
ZXJuZXQvaW50ZWwvaWNlL2ljZV9pcnEuYyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lj
ZS9pY2VfaXJxLmMKaW5kZXggY2Q1OTU3OTU2OGI3Li5mYjQ4ZDMyNmRjNjkgMTAwNjQ0Ci0tLSBh
L2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2ljZS9pY2VfaXJxLmMKKysrIGIvZHJpdmVycy9u
ZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV9pcnEuYwpAQCAtMTA0LDExICsxMDQsMTEgQEAgc3Rh
dGljIHN0cnVjdCBpY2VfaXJxX2VudHJ5ICppY2VfZ2V0X2lycV9yZXMoc3RydWN0IGljZV9wZiAq
cGYsCiB9CiAKICNkZWZpbmUgSUNFX1JETUFfQUVRX01TSVggMQotc3RhdGljIGludCBpY2VfZ2V0
X2RlZmF1bHRfbXNpeF9hbW91bnQoc3RydWN0IGljZV9wZiAqcGYpCitzdGF0aWMgaW50IGljZV9n
ZXRfbWF4X21zaXhfYW1vdW50KHN0cnVjdCBpY2VfcGYgKnBmKQogewotCXJldHVybiBJQ0VfTUlO
X0xBTl9PSUNSX01TSVggKyBuZXRpZl9nZXRfbnVtX2RlZmF1bHRfcnNzX3F1ZXVlcygpICsKKwly
ZXR1cm4gSUNFX01JTl9MQU5fT0lDUl9NU0lYICsgbnVtX29ubGluZV9jcHVzKCkgKwogCSAgICAg
ICAodGVzdF9iaXQoSUNFX0ZMQUdfRkRfRU5BLCBwZi0+ZmxhZ3MpID8gSUNFX0ZESVJfTVNJWCA6
IDApICsKLQkgICAgICAgKGljZV9pc19yZG1hX2VuYShwZikgPyBuZXRpZl9nZXRfbnVtX2RlZmF1
bHRfcnNzX3F1ZXVlcygpICsKKwkgICAgICAgKGljZV9pc19yZG1hX2VuYShwZikgPyBudW1fb25s
aW5lX2NwdXMoKSArCiAJCQkJICAgICAgSUNFX1JETUFfQUVRX01TSVggOiAwKTsKIH0KIApAQCAt
MTM4LDcgKzEzOCw3IEBAIGludCBpY2VfaW5pdF9pbnRlcnJ1cHRfc2NoZW1lKHN0cnVjdCBpY2Vf
cGYgKnBmKQogCiAJaWYgKCFwZi0+bXNpeC5tYXgpCiAJCXBmLT5tc2l4Lm1heCA9IG1pbih0b3Rh
bF92ZWN0b3JzLAotCQkJCSAgIGljZV9nZXRfZGVmYXVsdF9tc2l4X2Ftb3VudChwZikpOworCQkJ
CSAgIGljZV9nZXRfbWF4X21zaXhfYW1vdW50KHBmKSk7CiAKIAlwZi0+bXNpeC50b3RhbCA9IHRv
dGFsX3ZlY3RvcnM7CiAJcGYtPm1zaXgucmVzdCA9IHRvdGFsX3ZlY3RvcnMgLSBwZi0+bXNpeC5t
YXg7Ci0tIAoyLjUzLjAKCg==
