Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C111606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 11:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=vFyhQHVf;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=H7Af7yAP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5AC3D80EC6;
	Wed, 23 Dec 2026 11:31:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xretEn07CPyS; Wed, 23 Dec 2026 11:31:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C4CAA80F1F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798025483;
	b=NDRUFUiq7vDnj2JRPIwmFVvXEtpkK+m1VoaVg3HxgMFFAD0UAMce2av5J6Z/AeZihwyN
	 7qTUw3woc32kwJYWbKIy8gAyWaCi448nluDQyx0hpo80OCUBRdpIYOBa2zc0kVr+TjVr3
	 tWtl4QmLHgiiqpSAIo+QUXc1wEX9ppxftMjzf+r4K1ZPpEO2j0NosFuWyZnFqeO1wH6lt
	 dWHJI6w1JV/HMp4MzMqWf75Cr19Pgr1fGyIOpm6UC3XDTc9vkb4f7L4yhvVmB5RQSmt4R
	 J7ukrmMC7asjhbIRUfemDNNurSt5A8IfKp+j1fVbmbj/lKoaryELb57Dld57fPOwgWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798025483;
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
	bh=HXJd6S1gSZGoBzk6sUxf8e18S9ygpC8XZzvr5TfozdQ=;
	b=iDcuu18yi4Nf2aobjr0twSrwivzWfYYoh8WaVdtGVibgsKosaj2f0fUYoi+zGjvh0eyC
	 Fy4mRIazDbSjdKDNAOUWlVLEXPhiQZaJmVSsTOyESwESwM6P41ABTBML3ovcKDOnOARUK
	 E3b7dlX4S1/d7n14sFlBlSHqrUNg3rhAHw5JOssPaROEdSrjoO0D+R6HxmoTLxpsFQmxx
	 W6LyCsaQFeWQuyTdtOTqFaQYYacnkPUfyAPO4yjwIGFHQ3qYmv0FqqENaWAl3aHCUmn32
	 mwIsY1NnBv5GLdQiKa1fmUEmearz64em080jcDFAtl6KiIC31KaCGuzUmVdEx4BL0tA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=criteo.com;
	dkim=pass header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=H7Af7yAP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798025483;
	bh=HXJd6S1gSZGoBzk6sUxf8e18S9ygpC8XZzvr5TfozdQ=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vFyhQHVfHOjGP9e2kqUjQDTiyMWnYF6fbPIDCFn7Ti15LfdSeCH2GvFOi6IRoYeI+
	 JbRtoKUmkVFEYiUXMY1KQFPWHitBUQTw/vG4LcIqPK4fe5iRg1ONtUeHZh2nmxd6wI
	 SI7X6zvP+k4aRC12ZG+5tTW2rCFDzmJd8daBjM9U5CkRw8ELW+VEPhrNkN+UFa2xGn
	 cMh8sfun7KvaYmcSxqKoRQzwa9LxcWjnYpat8vi7etWuKHlpar+Iu3IZ0jLslvIWMA
	 8fQjyJTU8KAwd0sh004uzsLQ6GaOmX4ziHJ/j6vufy3iBUbHKCZCJkFSNYQ/O8rkaG
	 JQyMmjSzo20Kg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C4CAA80F1F;
	Wed, 23 Dec 2026 11:31:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F53175
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 11:31:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E8AB380F24
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 11:31:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tt0wSX1LVob1 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 11:31:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 362A080EC6
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=52.101.69.6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.101.69.6;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=d.claisse@criteo.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256
 header.s=selector2 header.b=H7Af7yAP
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010006.outbound.protection.outlook.com [52.101.69.6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 362A080EC6
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 11:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HXJd6S1gSZGoBzk6sUxf8e18S9ygpC8XZzvr5TfozdQ=;
 b=H7Af7yAPoW806afP0KECENfDbd+G9f3iLfqjpIQM6UrNeOUX1Pd2ri8N0V915HQRM+8lxP+8/tPY8nXFt2BaU9+kw44HxVvtpo+ldGDCGtHIDAJ/7iOuBXch8MWAqca4Mj8L/AlDoI468jWgjdMmiREfS9j/7vIhjeoMXbSC7WGEeYtdRfbzIPvHhK/K7lDhvStqWFtLhnq+00Gby8BUPZ0h3XqL1kEsedMF0b4S6gI7vFJKcTd3WWtsIwbpZnYVFz1pfrbWHMzWi/47+bbFNCOFezOTPjHPaXUNt0mDboilaHZUAV2s4v081MK+b4Zep7WHcGPorEXR/aegi/KJ4w==
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com (2603:10a6:102:20d::21)
 by AM0PR04MB7106.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 11:31:15 +0000
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff]) by PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 11:31:15 +0000
From: Damien Claisse <d.claisse@criteo.com>
To: "konstantin.ilichev@intel.com" <konstantin.ilichev@intel.com>,
 "michal.swiatkowski@linux.intel.com" <michal.swiatkowski@linux.intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
 "przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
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
Thread-Index: AQHdkWzXrhu+UTzId0WKozGrINt/NLdo67wAgABWBoCAAECgEIAAvWQAgAA/k4A=
Date: Wed, 23 Dec 2026 11:31:15 +0000
Message-ID: <20261223113107.1523970-1-d.claisse@criteo.com>
References: <ayt7nMN6IZgKHyor@mev-dev.igk.intel.com>
In-Reply-To: <ayt7nMN6IZgKHyor@mev-dev.igk.intel.com>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: git-send-email 2.53.0
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
x-ms-traffictypediagnostic: PAXPR04MB8974:EE_|AM0PR04MB7106:EE_
x-ms-publictraffictype: Email
client-request-id: d99d2e83-fe04-4009-b54a-d493fc452180
request-id: 1170b9a1-baef-42b3-de72-08df60e8414d
x-ms-office365-filtering-correlation-id: 1170b9a1-baef-42b3-de72-08df60e8414d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|7416014|366016|1800799024|261028144727099003|22082099003|3023799007|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261021135927099003|261026140227099003|11063799006|5023799004|38070700021|18002099003|6133799003;
x-microsoft-antispam-message-info: PgMUAciTXFAfZ81rTfgelLVNYx6PX5oAp2LsbB+IIHEoU9fuHtfZeTS3lurQpmueOPqqhGWluJnqceNCBF/ekFa+H1Yv/DG1sjbQ0EA/YkSMMoUlaAmBQtN/Tklo5vYT8VSqjcE9EyCZzn1n06JRnhBQBgrqgLc9gcd/Ix9aR6Dc+JlSwCGIBAAuI1pm7CC0oCYGV3+E4Fwvi57FxX6eCLo4bnwQ08oyBiU/WrxszrZ3hkPTLjEWd9pgbkOonKxSMCv4IejrMJ0/cXLWbKU5BF5DFJci0DDQUAZivVyns/lqUVMcNBSIidEF4ThqZBc7uFsv7xAJopONoH6m/MXH7RcQHcFPTd4SE9odasU6PBwuT9xW2oKh5NmjcyQU29EBj8PSxDjUdmvEFpWr1I9CBzHjZruajAzniULap2sc1EvFvyaJZWyQQGP4DpVIvOHjK25I2bG/6uOpHJUbtkZFNwuTYAMN3ITCSJhbYpgFrcrKvUXEhbo+i6lLw5wsRoSBeB9yMBBS32pJdRkrJwV/oYNiQ8UMhjMMyN72cGl/MfCraecxwkA6VR7OnrbOC+v60jWrXTsxFYCifDaPHrDS4LKguNJnXEjtGSSXYUCPQ2izkoN75EVD55A5VKYwcMibAWpj+s5legCpPgVp+/AFR5dcNNoz3VN+O+CEUk+pWEpbuADU17WwidPcXh/zoEQL+d3QRA9St3M0d/eytGlqTWj6+h/VjlzXCwOMs2P/c6c=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(261028144727099003)(22082099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021135927099003)(261026140227099003)(11063799006)(5023799004)(38070700021)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MmNsUDlVZ01JUXZPVTlSYmdJVEE0ZVVSMENMV3YyaHVNN2dCajl2ekV0dzhP?=
 =?utf-8?B?S2hlSTBBNTlpZnIwUENBRjRxMmdob3oyY0dIK29GYVFaaWY5Qko5RzV0SnpC?=
 =?utf-8?B?d215WHhSalpBR1JMSHcyNHE2cWdKUCszSEVWYWkzNTQ5ZVR5ZlRxdjVrNVhQ?=
 =?utf-8?B?Q05kOVkwaGhUQ1c4M2tvUkpPdTI3cDlhSVA1NjEwaFp2NnhzVFcvcU8rZE9Q?=
 =?utf-8?B?SUdTZDNqMnN1NU1Ja1dZWDZzenN2Qy9ZY3FCMXVLUFYvVVphUUtFN0xnaHVl?=
 =?utf-8?B?OUFvZUxFZFlzaC9LSUFOVWZ2a3JHZk8rd3RGb0p4dHM3bDNMalFaRXd5aC9r?=
 =?utf-8?B?SXA4SnBCMmFsVnI3SDJuam1EWDdYZDQyKzkyNWFOTHlabDNCaUF2ZEJYUllR?=
 =?utf-8?B?T21rSXdlWUkxUXc3d05RV3NyM2dTS2ZBMlp0dytpR0kxUjg4MWJrMWZaTFdt?=
 =?utf-8?B?YUtEM2xyWmxEb2Z2U3hGaFVZWTdLbFkxRm5vRm0zaUxxaW16b0gvQzdBRGpv?=
 =?utf-8?B?cStQYVowOTllNExvT241V2V6Y2pyVVBHOXpQWWR3aGJKMTVFb09LM1VJTEVS?=
 =?utf-8?B?Ymo0NDczWTNDRC9rK3JsQmEvUGFiSnQ4YjJLL2tzRW5helkrYjYvd3hweXpK?=
 =?utf-8?B?bFcrNlVUMHdGNnhBSWl4MnEzbDgrQVRyWlRjQk1LbDNleEdGeVVWTk1xb2lQ?=
 =?utf-8?B?TExkOVBLQ05Tb1NGM1VDdG1SYy9RMGgwQVZTTEk2akptRUNSTlp4RGJ0N3FD?=
 =?utf-8?B?Nm13a0pMZ1l0TmVQbUo0Vml3R3NTM0hmUFJWTTR0d1VVWC9STnhpRnJGdjRZ?=
 =?utf-8?B?cUhpKy9GUmxmWmtCZEF6cjdIOU9KTW9rU2RlelhlQ251cG5GQzNQMFRWVXJx?=
 =?utf-8?B?bEVNL3RWMVJPNEpDMDcxNXdqTjVuUi9Mbmc0b21OUGVFeHo4WkZxTDRxdmI0?=
 =?utf-8?B?ak5VRnhUbGNhQTlNZ2JUN212RW5mbkYrWk42ak1tNGVHeTVGRXZ6dUFodHZ3?=
 =?utf-8?B?UmQ4UC84Z010cGkzNHFvalZVQ282SDVxOWpZdkJzYjdKeEJIYnNUQ3NJeUJk?=
 =?utf-8?B?a2Q0cmd2Y1Q5ckV4UjQxclNnQWhHWS9QSFlwdXAzbU80eFNkdWJHNzdhWTUx?=
 =?utf-8?B?eXJqU1J0Q2hVWVl3LzhudmVLQm1aVkV3bVNRT0lLd0p6ZVFmRUtBN2cyczJZ?=
 =?utf-8?B?L2ZHSWVhWVplNnN6SFBCQ0pGQXk1TEdGOUNMclRJZjdoNDZSSE1VRTREaWdE?=
 =?utf-8?B?cnVYUU1Ec1RGZjMxQXBJTWw3dG9xNWo1MnFRV2c2anVmUmRsRDJDTTg3Vzlv?=
 =?utf-8?B?TzhTL1hMcElLZjJrV1NXbnhiQ1V6eFFKc3FyRXFDU25sWjdwN3VMVUN3c1g3?=
 =?utf-8?B?WFRLMDBqQXBobHF4NzFITW5XUTJ0SlkrbXFrWldUNzBMdjN2a2s5MFBBMXJD?=
 =?utf-8?B?aTV3S21NL09CTE1jOVE1LzdWU2NNRjdOK3NQejlkVk5seFZOMGw0SlkrVElU?=
 =?utf-8?B?Z245Rys1SEc2WW1uUHExZStSS0VVNm5IeThlMDhVangwSW5SL203Q3lsVGVJ?=
 =?utf-8?B?dkJSK09MeTl0Nmkyc2tQWlMvL0lCN2dWR2tyWmY4QlZSbjlxWWJ5TXNaWnh1?=
 =?utf-8?B?VlNYTDRXMWhLYmFoVGE2Q1o1R2lzWUZWTENYOHpOek1MVEduOGhNbk11UlRR?=
 =?utf-8?B?WmFtMmNXMUdPWXl5U3l6Z0dwU0pZWWw0MzNTd2Nvb2ZLOVlqeTIvNW8wNDBC?=
 =?utf-8?B?d0w3bUprYjNqK3haL3NXV3AyYUdyMkNIUk9RQ3NGNUg1M0V6blBlTFhFSFVO?=
 =?utf-8?B?SW9KbjVkbHQyaHdVVTU0WllqbFYyZFo5cmhtWnhFVm1ORlVwSzYrUkdzWTBF?=
 =?utf-8?B?ckFPVHZZUCtOTlE1QWVPeVZHdy9VQjcxUit0RFA0TktmWlV6N1BkVGUxdFJm?=
 =?utf-8?B?V0tyTUhwMGJpRjdyZG0xTG10cGtSWEVsSGE0anplbDkrQ0Y2WThqUUdDdmxX?=
 =?utf-8?B?dHA4VkdpWTJFVkVRUmpBVlphbFBObEphazU0U1NBQS9UazJQblB4QW1sZk9q?=
 =?utf-8?B?UzhKNWVTK2lKNmZnM24xMFBydGJtaVJMSmVrTmxjMmtvU0c2NmFEMmc5RVRo?=
 =?utf-8?B?L0Y2dFplemxxVHh5L2x2WTlac25wdjRYWmp0R1VnR3RkdmNwYXFTdkJjYjF0?=
 =?utf-8?B?QVBSTUpaN3Y3dEVVbVlBMjBZeFhrY09XbHpSK0ZJdEtvNFVOZlJRa1d4OHNB?=
 =?utf-8?B?Yzl6dnpCRGFtZjVGay9nckZlWHFPYXRub0Z4eFlGb2gvNjI2QTNxVm41bGJ6?=
 =?utf-8?Q?ygWDnmLXZbK+Ei+wnz?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3611AB571CBEB3419A82AE576E3A79CB@eurprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8974.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1170b9a1-baef-42b3-de72-08df60e8414d
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 11:31:15.3913 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XmDB2niyBxFIel5GWmqgQDPLQOlRiRkh6yoJh41QyPMgGnAj9ZmKNYVGFWzo1CkPS226cnJ8ivq9+2m3z8Z52w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB7106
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMDg6NDM6MzRBTSArMDEwMCwgTWljaGFsIFN3aWF0a293
c2tpIHdyb3RlOgo+IFdoeSBub3QgdG8gdXNlOgo+IGRldmxpbmsgZGV2IHBhcmFtIHNldCBwY2kv
MDAwMDoxNjowMC4wIG5hbWUgbXNpeF92ZWNfcGVyX3BmX21heCB2YWx1ZSA2NCBjbW9kZSBkcml2
ZXJpbml0Cj4gYW5kIHJlbG9hZCBhZnRlciB0aGF0Ogo+IGRldmxpbmsgZGV2IHJlbG9hZCBwY2kv
MDAwMDoxNjowMC4wCj4KPiB0byBpbmNyZWFzZSBwZi0+bXNpeC5tYXg/Cj4KPiBUaGUgaWRlYSB3
YXMgdGhhdCB1c2VyIGNhbiB0d2VhayB0aGlzIHBhcmFtZXRlcnMuCgpIaSBNaWNoYWwsCgpZb3Un
cmUgcmlnaHQsIGRldmxpbmsgY2FuIHJhaXNlIGl0LiBJdCdzIGEgZ29vZCB0aGluZyB0aGF0IHVz
ZXJzIHdpdGgKY3VzdG9tIG5lZWRzIGNhbiB0dW5lIHRoaXMgdGhyb3VnaCBkZXZsaW5rLiBCdXQg
SSB0aGluayBpdCB3b3VsZCBiZQpuaWNlIHRvIGFsc28gaGF2ZSBzYW5lIGRlZmF1bHRzIHRoYXQg
d29yayBvdXQgb2YgdGhlIGJveCBmb3IgbW9zdCB1c2UKY2FzZXMsIGFuZCB1c2luZyAyOCBjb3Jl
cyBvbiBhIG5ldHdvcmtpbmcgaG9zdCB3aXRoIGEgMzItY29yZSBDUFUgbGlrZQpvdXJzIHNlZW1z
IGNvbW1vbi4KCkFsc28sIGV0aHRvb2wgYWxvbmUgd2FzIGVub3VnaCBiZWZvcmUgZWUxM2FhMWEy
YzVhLCBhbmQgaXRzIGNvbW1pdAptZXNzYWdlIHNheXMgaXQgc2hvdWxkIHN0aWxsIGJlOgoKICBT
dGlsbCwgdXNpbmcgZXRodG9vbCB0aGUgbnVtYmVyIG9mIHF1ZXVlcyBjYW4gYmUgY2hhbmdlZCB1
cCB0bwogIG51bV9vbmxpbmVfY3B1cygpLiBJdCBjYW4gYmUgZG9uZSBieSBjYWxsaW5nOgogICRl
dGh0b29sIC1MIGV0aFggY29tYmluZWQgJChucHJvYykKCiAgVGhpcyBjaGFuZ2UgYWZmZWN0cyBv
bmx5IHRoZSBkZWZhdWx0IHF1ZXVlIGFtb3VudC4KClRoZSBxdWV1ZXMgY2FuIGluZGVlZCBiZSBj
aGFuZ2VkLCBidXQgbm90IHRoZWlyIHZlY3RvcnMsIHVubGVzcyB1c2luZwpkZXZsaW5rLCB3aGlj
aCBoYXMgYSBoaWdoZXIgY29zdCB0aGFuIGV0aHRvb2wgaGVyZTogdGhlIHJlbG9hZAp1bnJlZ2lz
dGVycyBhbmQgcmVjcmVhdGVzIHRoZSBuZXRkZXYsIHJlcXVpcmVzIHJlbW92aW5nIGFsbCBWRnMg
Zmlyc3QsCmFuZCBhZGRzIG9wZXJhdGlvbmFsIGJ1cmRlbiBjb21wYXJlZCB0byBhIHNpbXBsZSBl
dGh0b29sIC1MIGNvbW1hbmQuCgp2MiB3b3VsZCBwcm92aWRlIHN1Y2ggZGVmYXVsdHM6IGV0aHRv
b2wgd291bGQgd29yayBhZ2FpbiB3aXRob3V0CmRldmxpbmsgd2hlbiB0aGVyZSBhcmUgZW5vdWdo
IHZlY3RvcnMsIGFuZCBub3RoaW5nIHdvdWxkIGNoYW5nZSBvbgpoaWdoLWNvcmUgc3lzdGVtcy4g
ZGV2bGluayB3b3VsZCBzdGlsbCBvdmVycmlkZSBpdCBmb3IgY3VzdG9tIG5lZWRzLgoKSSdtIHNl
bmRpbmcgdjIgYXMgYSBzZXBhcmF0ZSB0aHJlYWQuIEZlZWwgZnJlZSB0byBjb21tZW50IHRoZXJl
LgoKVGhhbmtzLApEYW1pZW4K
