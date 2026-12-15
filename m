Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AFF606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 10:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pMDNIRE1;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZGOWUC+B
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 81C3860A7E;
	Tue, 15 Dec 2026 10:34:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nm3crAfG07Zf; Tue, 15 Dec 2026 10:34:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C0CA060868
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797330841;
	b=dH+A69Pususn+jwJF3zPvOiBfu5ONc0eop5+yvCU7mRuPkYhojBnkawuXWAIQEwb2/sP
	 MjHPQWOgFYM1/rrKazduXweeVtXFmZCZ7vV7dnOhEArPq1vIBj22HcXDqAXFsjCp8jxng
	 83qnn0dIA0mDKJ0/nd8pc7Auck+CdW7trg4f9sE7WUY3lVhB80FsQr44WpIykZXvGTMwV
	 iF3cbhpLUMT7SIl39np9+hlF2j3sxrdwEBypXPzv6Yf8zhF4CJsiDh/6dxm1dwXtUnfVn
	 nScLw7JxFnYA1PbVK/M+9hyQfpsYnpgp9B0ftc4C1p3qJki/oY6asXyDEQQlQD0TmCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797330841;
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
	bh=Epa+Bmpm/4NBCJa8u2H2eNnoy0uwwqMJQH+aixSOao8=;
	b=IZW2l5DaV0GIpXWT0elsTRRO2J88EwJm3z1Zkf9iOJmAbs6D/5hW3Ua/uVqFdXS32yWj
	 rbQ23lzSZqloT57V9R7M/rJRYSlp1pfcY4kkGaZXn9wSjqB/D0I2tIKDe4o3usNuaqJ77
	 VHnfRk6b0znX7rnxg29/YytiWPsGYfccz0Nsiz8bgwUtSjAX7gfb3iVHWSQJ/P/Z40JrJ
	 nQt1oWNfCfDOrDuFJVN0Q/vbZaPWasmB9w3Wk1n/6ciw5uot9Q4oJ7TebcvGhc2NuQVaN
	 qmESNM6cD2JIRDyjvse9Drni9VGdiaY5ZBHHVWjOn0JqAQ86qPDyUeMIR56bxFrGsTQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797330841;
	bh=Epa+Bmpm/4NBCJa8u2H2eNnoy0uwwqMJQH+aixSOao8=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pMDNIRE1tnbJ72ATHoCl1Rlvwo9SeuLYwbbCL7qLapqqFkQJJLQYuTMapTepQobw6
	 YO5gX6m1Vm00apP2YtBUA8RYhqOAuZn9lbpEBeVvlBwnRScHQW9tI+En1b/vlxZRU1
	 kqcpB+0Hj8TuNEKuPD/1YhSDlHzsBpqUWc2BT8muzYDhWgiWNJ1GweffuxCiuxOU0q
	 V3gLaBhyhraJS464TEKORayUhs+9TGeKIspq/zizMNBJ8tP3v/ieW04bqecFi4r8wS
	 Lf1ADoEckj7E2lQMmD1HVr5/4k3rVuVhW4OZHHk7fHsBvJxg9HE4dj4dcqAK0c2nTA
	 64lWhrkk6tjqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0CA060868;
	Tue, 15 Dec 2026 10:34:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C4D3ED3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:34:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C29E980F3C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:34:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cevHxyHwMPvZ for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 10:34:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0CFE680F3A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.14;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=ZGOWUC+B
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0CFE680F3A
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797330840; x=1828866840;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Epa+Bmpm/4NBCJa8u2H2eNnoy0uwwqMJQH+aixSOao8=;
 b=ZGOWUC+B5IljwL9lfQPO2NLtm13S2NRlH1ZBn/AvKPfPCVyIQjy8miUQ
 FFNRW64+D/14o4e0wBTQ7j+8g9E+En+i9x9/Qk2aUdtFFdYW0NxRBuZE5
 STU1ufftMe+C1TttrMQCKEpdGBVyOEZ9F87xq2utZ2FlEezs8e3Q+O63s
 mHBQ8ReW1seNP/pi9SXAL06MPgZGpSQ3nZCIeFFPpLNjYuB1vqTrQeQLE
 dPMwpImNXEl5CEi3PpyjQJRxIaqJ8XcCSRlmvB7tifgA1WG/GPRg0Fki6
 Gu3Ev8p9fvttxqTbPAq+0fdCzS4hN9ruWzZfEAf5Hp0bgNcdSh/6H8AJZ Q==;
X-CSE-ConnectionGUID: J1BVdMKaQvSu8ds2/VSTVA==
X-CSE-MsgGUID: rc2HQWdcSQK4eKzDVf9viA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6349126"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6349126"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:33:57 -0800
X-CSE-ConnectionGUID: u3lrDkMCTI2nCg3iU+9FJg==
X-CSE-MsgGUID: veS/tZzkR2WzHajJ8An3Tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17026666"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:33:57 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:33:55 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:33:55 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:33:55 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by IA0PR11MB8400.namprd11.prod.outlook.com
 (2603:10b6:208:482::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 10:33:49 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:33:49 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Kuniyuki Iwashima <kuniyu@google.com>, "Lobakin, Aleksander"
 <aleksander.lobakin@intel.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>
CC: "Chittim, Madhu" <madhu.chittim@intel.com>, "Burra, Phani R"
 <phani.r.burra@intel.com>, "Samudrala, Sridhar"
 <sridhar.samudrala@intel.com>, Brian Vazquez <brianvv@google.com>, "David
 Decotigny" <decot@google.com>, Li Li <boolli@google.com>, Kuniyuki Iwashima
 <kuni1840@gmail.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>
Subject: RE: [PATCH v3 iwl-net 1/2] idpf: Avoid double recycle on empty packet
 in idpf_rx_hsplit_wa().
Thread-Topic: [PATCH v3 iwl-net 1/2] idpf: Avoid double recycle on empty
 packet in idpf_rx_hsplit_wa().
Thread-Index: AQHdieI8CZIcv4qdIEKkNfVzQi4i/rdd67NQ
Date: Tue, 15 Dec 2026 10:33:49 +0000
Message-ID: <CH3PR11MB566895A8D8ECCECF14E3AFD09AE55F2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261212024044.658783-1-kuniyu@google.com>
 <20261212024044.658783-2-kuniyu@google.com>
In-Reply-To: <20261212024044.658783-2-kuniyu@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|IA0PR11MB8400:EE_
x-ms-office365-filtering-correlation-id: 149f9452-08e2-4053-b6d3-08df5a96e81c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|261021123027099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261009223027099003|6133799003|56012099006|5023799004|4143699003|11063799006;
x-microsoft-antispam-message-info: 3fLHd+bXta2WhhE7v5snRyDozJpnIALVXEkINBkrVXbI0PMki0U3akjRP4LjoppsDA1K0xUH6ND91bQP65tF2A038HMbmaB8t04niMlY6VdAwo8Ts/rANTP1G+JlGwY9Ot7ayj72eRwGExVyOFX7AHwENvB50sllp/on51LNPb+ygNmcAUKx8r3XuOPp63nm+E7KRB1oLg7MlcXNYIIoSV7WuHZRhwAXFp9Xq4chNbWgjmLA/eUtg/zvO58u9TMEFuFD0ploQGbGSpWqLMM41Dg0jJorPMZE5zHawFXJsD1c2/uCJccjwX+ast0IgoMFOMis6FkJmkF2q5etE+pSwNTpJJZSI2pfN2A3mNy1H+kRGnU0CW1wMzv9Do6wwNtgXRpyI7TViqNmUlGHWfi49gtHom3n9ypEg1CH3ht1665DGxTrCo58WjplnT5ilI9czak5REJnXfdfJ+l8WzV/FWX3kb8JZ4/C2PMvCiteUm55nXdn5/JvDlTEGP2sgcmQ7XMEwy1rgk0ZwUd9lcXEwFOrabtDrslxJseGpZc/9iC5qxwbwDCp74+65Et/vCP42accbnlTQMMgOrmYAgI1UgpissyDN+RsqU7UM2aKb/ny39Tx2uQjFZStwPCStYdHgxGiuCKyZ3WVYnInleXznc/lsRVh5M+XcbM8P9vzKaSvMJck8xnDCqsYsQvFtVwKjhKTPomwL5Ve3CbrK68d6EyvJ2eZNb2sCKhgHP7t1fI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(261021123027099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VjlaTWtVdi9LdTJXYkZESzZKYWcyQVVFbUhsR3Z2NmtYekh3UGVkWDF3RnN2?=
 =?utf-8?B?c0dwTUJuTndISit3MmRKYmp4RWZqWVhJV1FrajZSSGlQd2J0anNXV2RFNmNS?=
 =?utf-8?B?dFo2V3owY1QwQ3ZDNlZVaHpyMlUwbGhPRlc5MUkyR21XV3V0bE5GVmhYRTJh?=
 =?utf-8?B?VkM0UlhPc01ZL2xPN0ZaMUxYV0tGTzAvb0xpdnRzMlRhWFBFZWc4VXRMT0xx?=
 =?utf-8?B?YTd6ZkpteHlEdzV5dHhqRGpxSUF5MUxXTWlDUURvVHd1YVBCRlBHcXJUY05S?=
 =?utf-8?B?VmZVNVNRR081YXpJOEJyQ3RpdnB1dzl0TjJYZXZWc2VhMUhpRDc2ZlpJZklq?=
 =?utf-8?B?S2RBZTJ3Zk9sODhLK0cyM1pEMTF5dC9BU1lRY1BUR0lYZ2NrTVFPU0VtY2d0?=
 =?utf-8?B?eTFvd0xDeS9sTThmdUhCeVg1dlA2L2t1L2VQTlMzZExqZjNMdVpLTkgyNjIv?=
 =?utf-8?B?U2tLZjlTcktOTGt5RDcxT3Y2U3h4WXZoTmNTc0R5OVlsSHZiQURNb3NHazJr?=
 =?utf-8?B?UDRYUjRzc05rSjU5MGZPeGpvbWs0L2djMG5XbVRCNmltRVprb05UK0twVmxn?=
 =?utf-8?B?eUt3ZFBRd0k5UkJzT2dib0xzK2loV2lSRzhVQmlGZ2xMVDFvc0QvMnpDaEp3?=
 =?utf-8?B?VVBVTU5rOFVaMFZVeXpadEtSbHQ3VkVaVk5QR2pITTFCUmpTWXdGay85OWtu?=
 =?utf-8?B?SkVmQm9mTlVmUHh1U3ZSZmNaakw5ZGF5eGw0MVJhSkFDeVdpcVo2SFBraytO?=
 =?utf-8?B?WnIrOVFyRFBMQkJYUWhkRWVTTTViTG11SW9rb0lZYkZ5aDhHSlZBWTZGRHFq?=
 =?utf-8?B?b3I5NzliTEdQeHJUMG0zRjVOZXBHdG9aS1IyRVhkbERIcll2dGo1Snh4UVpP?=
 =?utf-8?B?RlY5Q2o2cHdUVGhtT2IyUUZEQ1RnbU1wdzZ1enJSWmJzTW8wOGV1Y1dSWng2?=
 =?utf-8?B?RmRzL1RQL3Aya3lCSDRnOXJqa0pySVNadEpTa09FYXdmYldDTkxpa3BEMkwx?=
 =?utf-8?B?SUxiTmxpaWlZU2ZRTURWdHJXNU5JT3JyRkJ2V0FNMndVeHNVS0dhT3A5MGZ5?=
 =?utf-8?B?akN0TWFjQlBjZlVvMVdMYko0YWd1L1ZUbEdMSmlUVHU1clowZkZkSGs4QmdN?=
 =?utf-8?B?TFlLUFlnOFRwUGc2K1lkbTBFMk5WQ3c0dXMwL0doUlp2SWNJb2RoeGtrTWw1?=
 =?utf-8?B?aEJjQjJwVnErMkxYbjg2UmJ4QlJQbGtsek5CbDVIOVZrVnJyZ2NEbDY4bnlU?=
 =?utf-8?B?b2xJUG1wTWt5VU9PT2x1Vko5Tys4MXE4Z29VSm1XbTZ1TzdkeXA0ejJPb094?=
 =?utf-8?B?ZnZNL0RGQytSS2t4Uzd5M2s2aVNSNjI3TytjMCtxR2o1b2JCWlJZeHV6ZlFm?=
 =?utf-8?B?TVJ3c0NZSkhPUXltZmllb3pET3NZRlZvbHYwWHVaazVWcHM3U3NNc1FHS3kz?=
 =?utf-8?B?QWdXNmFnN2dTa1dpRmZKMFhrZGlmbjdNQ2pSM21TY2RFbWdYS0ZKVGs0WVRC?=
 =?utf-8?B?MWt0RzJYYUErWjJEcDlnUlNDdGZqK0xNcERxV3VEazNNbkZ0L0VKbmY2c3BE?=
 =?utf-8?B?Qk52RFFtSDlRMXo4VEt4MGdHYStjWHE5bkRsVzkySGRDL3Roc3V6emVZWFo0?=
 =?utf-8?B?K3JPdFhGSWliTElNcTAyT3dSMUVJTmkrbGVtMEovN2xoLzFMaDlXV0tZaklO?=
 =?utf-8?B?N2dybmZ6bldGWFVocWVKRUhpcHVTbkh0S2xvUndWeEZ2V0dsVFJ6NnEwYU1M?=
 =?utf-8?B?TCt3UVNjWXBJSFJaS2krN296QkJmSk9kWFc2Y3o2MGoyaUd1ZytvR21Wa3ZO?=
 =?utf-8?B?QXZQVGVpT1FUVGpkODV5N2piYUpvQmkyTjVXSXE5eXNYNkNQb0VJaFplSzZh?=
 =?utf-8?B?NUwvRVBUczFKSUwzcTVmY0FyUUowOWtTczJUc01UZ2lrbFA2WHZYQ0NCdkhy?=
 =?utf-8?B?REVUY0k0R3BYdGtId0t1c2lieGZDOVBBZGwzYS95SHR0Tm9WM0dvS1l2cndZ?=
 =?utf-8?B?bjdDMnJwSHpNUlA1dlNJdTd3WDBFQi83QndzUU9WSFN5dUREOExDQXkrMlVt?=
 =?utf-8?B?NU1XTU1GSElRSlJ1eEttaFVRbVVoL2xGSjgwbmRtOGRrYU8yY2ZFd2JkMmpQ?=
 =?utf-8?B?cHFOZklUWitzbHRMczlqME15NHg4MEVxUDhIK2gzV1hnZEhvbE5KdkdQd0l0?=
 =?utf-8?B?RWV4eGlEdGl4SEhhdWJ3S3U0Wjg1d09VUk9xN1RLLzk4ZElxVjJJMTRIcEVZ?=
 =?utf-8?B?dmsrL1llaWZiNEYvT0ZxSEV2ZTJUZm5TdmhuNGx5TFFjNnhrNjROV2w2RTNU?=
 =?utf-8?B?aE5FeDIzdERzQnpsT1grb0M1aWxwK1JLWk1paE1QN2hPTnVMTWVUdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NK+jOkCSkMW3ervkULlQj1K3/3oFF9ZgooBhEi5MCrCCrWjjKpvszlfUwF1V++5kNVCArQ0OINdCK+0eMjYrQ2OqZ/kpjJdc33FK+n1+P4ZAp3bKQa0O5UFyb9wXentScZ5Pm+q0t/B9WlK6Q3bfsL3/j49AJPoAs7KI0SfvoonDRnNFQXeUWwH41EvMA8L8PPFkMRGVEZCQGT7yr7y14iKcrDAIY1fSbcgU/X8wXAcXeSEc1MEOWnm7F9N0pn+MOWHG5CK8Lkbw7GVmELUGoMNHMBlfmOviWzy9cIRedtzuffVIOXw/fyACV7ZGxnidl2rF9lPXWZ71/tj9zWCAWg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 149f9452-08e2-4053-b6d3-08df5a96e81c
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 10:33:49.4839 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qU68JReamfQ8PmHO39U8BTJA3jUTnOPbFXJXu0XJlKEowmmdSlc+h8eb0g7MLyBKNR4ywM1VwPlNRLQ4ryKRjC3gqiDpA74NRyRy+qRCm98=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB8400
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogS3VuaXl1a2kgSXdhc2hp
bWEgPGt1bml5dUBnb29nbGUuY29tPg0KPiBTZW50OiBTYXR1cmRheSwgRGVjZW1iZXIgMTIsIDIw
MjYgMzo0MSBBTQ0KPiBUbzogTG9iYWtpbiwgQWxla3NhbmRlciA8YWxla3NhbmRlci5sb2Jha2lu
QGludGVsLmNvbT47IE5ndXllbiwgQW50aG9ueQ0KPiBMIDxhbnRob255Lmwubmd1eWVuQGludGVs
LmNvbT47IEtpdHN6ZWwsIFByemVteXNsYXcNCj4gPHByemVteXNsYXcua2l0c3plbEBpbnRlbC5j
b20+DQo+IENjOiBDaGl0dGltLCBNYWRodSA8bWFkaHUuY2hpdHRpbUBpbnRlbC5jb20+OyBCdXJy
YSwgUGhhbmkgUg0KPiA8cGhhbmkuci5idXJyYUBpbnRlbC5jb20+OyBTYW11ZHJhbGEsIFNyaWRo
YXINCj4gPHNyaWRoYXIuc2FtdWRyYWxhQGludGVsLmNvbT47IEJyaWFuIFZhenF1ZXogPGJyaWFu
dnZAZ29vZ2xlLmNvbT47IERhdmlkDQo+IERlY290aWdueSA8ZGVjb3RAZ29vZ2xlLmNvbT47IExp
IExpIDxib29sbGlAZ29vZ2xlLmNvbT47IEt1bml5dWtpDQo+IEl3YXNoaW1hIDxrdW5peXVAZ29v
Z2xlLmNvbT47IEt1bml5dWtpIEl3YXNoaW1hIDxrdW5pMTg0MEBnbWFpbC5jb20+Ow0KPiBpbnRl
bC13aXJlZC1sYW5AbGlzdHMub3N1b3NsLm9yZw0KPiBTdWJqZWN0OiBbUEFUQ0ggdjMgaXdsLW5l
dCAxLzJdIGlkcGY6IEF2b2lkIGRvdWJsZSByZWN5Y2xlIG9uIGVtcHR5DQo+IHBhY2tldCBpbiBp
ZHBmX3J4X2hzcGxpdF93YSgpLg0KPiANCj4gV2hlbiBoZWFkZXIgc3BsaXQgZmFpbHMgdG8gc2Vw
YXJhdGUgdGhlIGhlYWRlciAoIWhkcl9sZW4pIGFuZCBwa3RfbGVuIGlzDQo+IDAsIGlkcGZfcnhf
c3BsaXRxX2NsZWFuKCkgY2FsbHMgaWRwZl9yeF9oc3BsaXRfd2EoKSB3aXRoIHBrdF9sZW4gPT0g
MC4NCj4gDQo+IGlkcGZfcnhfaHNwbGl0X3dhKCkgaW52b2tlcyBsaWJldGhfcnhfc3luY19mb3Jf
Y3B1KGJ1ZiwgMCksIHdoaWNoDQo+IGltbWVkaWF0ZWx5IHJlY3ljbGVzIHRoZSBwYXlsb2FkIG5l
dG1lbS4gIEV4ZWN1dGlvbiB0aGVuIGNvbnRpbnVlcyB0bw0KPiB0aGUgcGF5bG9hZCBsYWJlbCwg
d2hlcmUgbGliZXRoX3hkcF9wcm9jZXNzX2J1ZmYoeGRwLCByeF9idWYsIDApIGNhbGxzDQo+IGxp
YmV0aF9yeF9zeW5jX2Zvcl9jcHUoKSBhbmQgcmVjeWNsZXMgdGhlIHNhbWUgbmV0bWVtIGEgc2Vj
b25kIHRpbWUuDQo+IA0KPiBMZXQncyBza2lwIHRoZSBoZWFkZXIgYnVmZmVyIG92ZXJmbG93IHBh
dGggd2hlbiBwa3RfbGVuIGlzIDAgc28gZW1wdHkNCj4gZGVzY3JpcHRvcnMgYXJlIGhhbmRsZWQg
b25jZSBieSBsaWJldGhfeGRwX3Byb2Nlc3NfYnVmZigpLg0KPiANCj4gRml4ZXM6IDkwOTEyZjlm
NGYyZCAoImlkcGY6IGNvbnZlcnQgaGVhZGVyIHNwbGl0IG1vZGUgdG8gbGliZXRoICsNCj4gbmFw
aV9idWlsZF9za2IoKSIpDQo+IFNpZ25lZC1vZmYtYnk6IEt1bml5dWtpIEl3YXNoaW1hIDxrdW5p
eXVAZ29vZ2xlLmNvbT4NCj4gLS0tDQo+IHYzOiBDaGVjayBwa3RfbGVuIGFmdGVyICF4ZHAtPmRh
dGENCj4gdjI6IEF2b2lkIGluY3JlbWVudGluZyBoc3BsaXRfYnVmX292ZiB3aGVuIHBrdF9sZW4g
aXMgMA0KPiAtLS0NCj4gIGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lkcGYvaWRwZl90eHJ4
LmMgfCAyICstDQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24o
LSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZHBmL2lk
cGZfdHhyeC5jDQo+IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWRwZi9pZHBmX3R4cngu
Yw0KPiBpbmRleCBlM2E2OGI0ZTk3ZDUuLjRmNGM3YjQ4OGI2ZSAxMDA2NDQNCj4gLS0tIGEvZHJp
dmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWRwZi9pZHBmX3R4cnguYw0KPiArKysgYi9kcml2ZXJz
L25ldC9ldGhlcm5ldC9pbnRlbC9pZHBmL2lkcGZfdHhyeC5jDQo+IEBAIC0zNjk4LDcgKzM2OTgs
NyBAQCBzdGF0aWMgaW50IGlkcGZfcnhfc3BsaXRxX2NsZWFuKHN0cnVjdA0KPiBpZHBmX3J4X3F1
ZXVlICpyeHEsIGludCBidWRnZXQpDQo+IA0KPiAgCQloZHIgPSAmcnhfYnVmcS0+aGRyX2J1Zlti
dWZfaWRdOw0KPiANCj4gLQkJaWYgKHVubGlrZWx5KCFoZHJfbGVuICYmICF4ZHAtPmRhdGEpKSB7
DQo+ICsJCWlmICh1bmxpa2VseSghaGRyX2xlbiAmJiAheGRwLT5kYXRhICYmIHBrdF9sZW4pKSB7
DQo+ICAJCQloZHJfbGVuID0gaWRwZl9yeF9oc3BsaXRfd2EoaGRyLCByeF9idWYsIHBrdF9sZW4p
Ow0KPiAgCQkJLyogSWYgZmFpbGVkLCBkcm9wIGJvdGggYnVmZmVycyBieSBzZXR0aW5nIGxlbiB0
byAwDQo+ICovDQo+ICAJCQlwa3RfbGVuIC09IGhkcl9sZW4gPyA6IHBrdF9sZW47DQo+IC0tDQo+
IDIuNTYuMS45ODcuZzJlYzBhYjQyNjAtZ29vZw0KDQpSZXZpZXdlZC1ieTogQWxla3NhbmRyIExv
a3Rpb25vdiA8YWxla3NhbmRyLmxva3Rpb25vdkBpbnRlbC5jb20+DQo=
