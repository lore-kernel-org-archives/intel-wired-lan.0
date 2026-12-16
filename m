Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4066E606A324
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 12:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7bntiMct;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KS2QXPOA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1E03D60E95;
	Wed, 16 Dec 2026 12:34:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jSYvz3aEESMS; Wed, 16 Dec 2026 12:34:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9F664608EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424496;
	b=mMNEt3bIDBzj0M5z488wK1I5k2NGU/3UqaS5hSagcuq6Mv1bF0sZuFBHdBXAU/FGxY6R
	 UJSwI3PncvxilyQaWB98SVka/e03cEPL380cvqRxjfEOMp8372RlbF7uzhRgdSKcZCLy+
	 b1woaxs+d6gTYRUJ9rfHnOqHd1TqgynzrtNbWaOyMG1gAl05j2WEVujF34Xlwwc3XSsFX
	 7HdmV8IFdnwwnnepsYYNs0QwLTNgNDVWEB7/O9KePnTPLM2+zK/tov0xs87kcI0YUxhlJ
	 AsUWw9D0zKUX0VZK4KU/IwsBvhc5AehBg2cmoZJ3vTbzDc1j1SlJtBaMl5EZzGtQudg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424496;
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
	bh=yJy12IwKQzKuWGefsxT6ye6V3JFK5zmisSDVSnaquZo=;
	b=bv5YTCX87LONS1QYQ0TdBhqs0Q+jSJE/pH5Y6Fo8+WrYBELSwMeD8Q8oN4wb9wSrl6OL
	 RqM6pYslv50VXpel5jaizTSL3XkZ5njloNToR9nE10OhslxOLJdQhy9cOsWydEME7lutq
	 ixERdVgNpwZqoigXtHfNL0/HACS+cHLR79SgLzXyjPdf/x7C8m3SJOkp1TckKqHFBlnKD
	 QrqjU+xCR4aW4kUXRm47JNHeIjS4J3zLYLLMMak54h4GIA74VmS4AWwNLDu6C8Z2+I5KD
	 gMcWhhqknFTh0bCyoKQlxubidy89NyqKKXNqE8C/kaL/6vsQOaMpoBL5EGNf2g2o1Tw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797424496;
	bh=yJy12IwKQzKuWGefsxT6ye6V3JFK5zmisSDVSnaquZo=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7bntiMctQm93xx916MSWk7vZLNVGczCOy5zbLCC4oeHtuzwbg4bCih13wvdKK5pNK
	 0lwKzI0xMnfB/g3Nmu3uuvm/ClhQ8teDvKyjgKwAF8VKol4RFrfgs2um1vlaCA/op8
	 +mBEbtbH0jChb3On1EXmPrn8MZqTkrVdla2YDIQ9mj393urUEDjrCx15LG/YFYwjTC
	 04BmBiWfDW3e+SWNdl/QRuS7f/hpzjcV6DH6h45DGKEONMQS04AYWn+7TSt0qjRQe3
	 2tQxx6gm+qvdMq6ZdELWxzvonFOurY+c9baAAsI34iJzBYCN2s2k/TAz7pRD1mC0Ef
	 mDDJXTOeaZDzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F664608EB;
	Wed, 16 Dec 2026 12:34:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 28CB12FB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:34:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 266C540BFE
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:34:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZeANaKwBL-uG for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 12:34:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 24E7640BE4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.10
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.10;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=KS2QXPOA
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 24E7640BE4
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797424494; x=1828960494;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=yJy12IwKQzKuWGefsxT6ye6V3JFK5zmisSDVSnaquZo=;
 b=KS2QXPOAHpnGcqKrefCjNQ0sEyXgc6A376IJmGMPvjkDolqyeIdoUVWh
 Zbog5zs8Bqt7hO6l0TGo2Ml0CnmKis4F6mgUSf6dJt2B/5w5ZnBmHsXTC
 EqeEwtTNBqnSJ7AEsQjePJ8YQE6ONCdRzWDWZi9R1c7rFLVpgZSnHTXpK
 NLikzvOgBaTf3Cx2dC7Y8PZRKOLHiV5Y7MtjCcQpdJfDNVYaHcYrSSjHL
 CVC8F1Soyd2qiZaP9yJNLOGqG/MywTl/6dk+Olqxm0GfK/EN7ck6eG/sr
 MGsbiVe7BR5v8I8KYn1q5/6N6ON22F9CcdfwyC7UK74MmntzhtKVYb8ad g==;
X-CSE-ConnectionGUID: teMw6l4RR/a1gbgXAt3C8w==
X-CSE-MsgGUID: T+aNiJNJRA2O8dDeogQpfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6465975"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6465975"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:34:53 -0800
X-CSE-ConnectionGUID: h8fUbB1bTPusaazHf7r+Mw==
X-CSE-MsgGUID: h3MCqwGCTU+6nRi0n8ybOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17451491"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:34:52 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:34:51 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 04:34:51 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.23)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:34:51 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by DS0PR11MB7901.namprd11.prod.outlook.com (2603:10b6:8:f4::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Wed, 16 Dec
 2026 12:34:47 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 12:34:47 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: Antonio Quartulli <antonio@mandelbit.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Janis Edvarts
 Lacis" <janislacis06@gmail.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, "Kurt
 Kanzenbach" <kurt@linutronix.de>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, Heiner Kallweit <hkallweit1@gmail.com>, "Joe
 Damato" <joe@dama.to>, "Rafael J. Wysocki" <rafael@kernel.org>, Sven Auhagen
 <sven.auhagen@voleatech.de>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "linux-pm@vger.kernel.org"
 <linux-pm@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net v9 1/6] igb: don't wait for RTNL when runtime
 suspending
Thread-Topic: [PATCH net v9 1/6] igb: don't wait for RTNL when runtime
 suspending
Thread-Index: AQHdjUf1/J3C4NvVQ0yTMflds9yo3LdfgKjAgAAD3ICAABLbAA==
Date: Wed, 16 Dec 2026 12:34:47 +0000
Message-ID: <PH0PR11MB5902A9A78E7FDDE6013E27F5F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-2-antonio@mandelbit.com>
 <PH0PR11MB590273FE4A427DFF43378C63F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
 <2dcc0168-eb2c-4815-b826-659a8ab81064@mandelbit.com>
In-Reply-To: <2dcc0168-eb2c-4815-b826-659a8ab81064@mandelbit.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|DS0PR11MB7901:EE_
x-ms-office365-filtering-correlation-id: 99bd41e5-55ce-49ae-3369-08df5b70f85d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|38070700021|18002099003|10067099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261009223027099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: LM2rqJfJP0AVJxkRxnR+OlnIvmtkWqGZbifYXy3tsvCKVelptpMW7dAIuxpZyHsER/LjAGO9hY/OQuuhrRAZU1wDR9+zM91x1AQo8Fp0pgL1MCQIa8hN/fvr4x2BqXBHTjt5xVG3fnh+pi4tONKgvrI6M0au509V2VJrLhGZ0BZRaJ2H3iDI2N7mhYeqmijPRDh8wl+iJgOvUlAsDvv5QEUON9Hu76KKJB/mMsLcQ+n6nWOot+kupMlHTUfm4V5qiDCaj66GjBkIyOMLv8AppIOBcFmoRKQ4LB6F0Z1FEsgrgXavu+PBepAdNZD7quJjH5PT6iGNO8N5dY8G4ljpoMp0ulGt1xlSHsaV6UZKHsv8sJLtJrKuwxrHuQbmFPlNX2yWf4GojHiu6sgLRQdzmpdx4I/aXvOfOiUcrzVw6lCQfoX27k9/g4nfhvm7DaWADa2CUTs63YPxpIDfanPha1whVBWJ1kLasi8SPzT3nevo12v5pD7CC7dmKWeN6eG1CK5G9pGjZWU8hacz+ptQvWrbDoCmYqGKYLTkbShrKrxmE8aIiVnho/RvLbEAjWv4mOXb21uNxFzZBBktdkOdLlfsDbCaC/GZMdWRUEiUs/+AVC+BVGm2Bjp/Q81RJzQwEoy79y9xFKln1+aQ3VICBvkqgRgy0cUh2RtO0sW84vjq1v68dyvi5IkGQhLFUYZmitbqcXeTuTpOyXKI3tQvqtz7CkJmAFoHWAMp+CQQo1U=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(38070700021)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OGIrM2JQbG9vSDBJMFdWZTh6M2poRWplazdCR0NNRDRKb2FpRFRKQUhOMXE3?=
 =?utf-8?B?cFJZY0EvVkl4Uk1UTVNUQkxnVHFGVHBsM3pCaG5WZlMzdzdGcGU4ZkxabWhV?=
 =?utf-8?B?SlJKU0pMVnFLT1gzMCtoRytPT29iTWx3bENScFA5dG96MTBmalJTNm9NOEcr?=
 =?utf-8?B?WWZ4VFR4cWVaZkowZXBwdnoxVW54bUdEMWpzeUR2SDR2NE9CVnd3VFdDR3lu?=
 =?utf-8?B?SFRpVlMzeER1Wk44U2hVaEM5bzUySzA3czZLYWE4SWN2THpEM3pxK2JQU0ht?=
 =?utf-8?B?MDNSb0NKZ2hIaHNCRWpzdEg2cUw2WGN4MWZ3VWFmdE5BNmQ2cHdVWDJBcUh2?=
 =?utf-8?B?ZU56NURla1NGeGJXT3FhVlRLVkxETFB2Y1h1OGxMcWlJMFJsUGxrK3VibFJI?=
 =?utf-8?B?M2xtRVNqSWJWT0ZycFVTeEVsckJXdGErcjd1U092b0lyakFQWGx6ZEY0SXdv?=
 =?utf-8?B?d2l2VHlVZEVDMHBSeGFBaWN2ak1jRDd2Q2JSMGE0OXFtdHZMSUhDSy8yTE83?=
 =?utf-8?B?UjdNeTNwblp0VTZPYWkzSDRjQ2hWa0hvS2dqTmJyN0JzTExxME5JYmRSdHlR?=
 =?utf-8?B?V3dMdUs3Z3hUTmIyMUNwa21PdjJIWDlQNk4vMFhML3JNeUV4QUlPc1gwYndQ?=
 =?utf-8?B?c05TeXBhQndVc3lvOGpUSTNhSnNNeW1qczNSek04U295OWtqbm9SbXNNeHcx?=
 =?utf-8?B?RC9CQy81cWlEVkV0R0xLQkQ2OVpCTlhYajViZEtmS3MrSmJDODNVMzFSR2dx?=
 =?utf-8?B?VUc1WklIYmRVY3hlUG9HUXdiZWg5d3FzVHdHTkFIaVhEMisxNkJKYjR6K3Vw?=
 =?utf-8?B?RW1PQU1NSGdtYWtEc0VTVzdRaDljRXJRTHJ2WEo5TXd5cmQ5QlNrOURmdkJ3?=
 =?utf-8?B?RHV0YWFYS3lxNit3MHdiUHhzcDlHcE9zTG5yaEd3QUx4a3NRS3FYbDFqY2tQ?=
 =?utf-8?B?ZlMvM2xqZDE0ZTM2dXJsNFEydENtak9RMGtTMytVZUVVUndkM29RTnQxVlp0?=
 =?utf-8?B?WHpKaDR3WEZRZVBVRTRhWGQ0dHYzdmpxRnliOFBTMW5GTlFPakcvQ3hRZjh4?=
 =?utf-8?B?bHJnRUs1TXAyMHFlbTBqbUJXRWtGQ1o5ZGMvZWRKSFhJM2M1Uk5mZm9TZlk1?=
 =?utf-8?B?SmliYjZvbzRGaVhVM09vZXdMZGVYNDVobzNjaE5QZHN1bTZhbnAxdHJhY2h0?=
 =?utf-8?B?NC9EQUpXY280cytLL0hKc3BZTkxPNmlJMjd3SHdzYlNURTZoclZseVhMUUsz?=
 =?utf-8?B?Y0JQQXNEM1pJc0gwbGljQ3ZZeFJYOFo3RmlnRGxBN0g5YmRVM0xvV0RnVERH?=
 =?utf-8?B?VGRRSWQzelZjSUZoNDdZbkl5dlcrN0xtYS8xTlZyblk1UXBXalpzdjdaVzRo?=
 =?utf-8?B?TTRsU2t3elhmQzNrRW1LeVBKOWlmYnRuUmd3WVdJYWtUUDRSQU9meFZYeDlr?=
 =?utf-8?B?WkhWOTlFK1NMcnNmN2FuRk5uZFpsZnVvTDlDenRJeHUyTU4xUTlGU0d6cXZP?=
 =?utf-8?B?NWdQTHpTVHRLV0RyL2pENW4zT3NyNCtXY1VrVEx1bkxjWEtpME51Q1lFZkpL?=
 =?utf-8?B?eU1CWXpxbDN6STEyWlFLRGh2VlFxd2FTaFV0Ty9JcU1XaHNlY3FPQVJUa3JV?=
 =?utf-8?B?QkFJRGVGbjRzUHF0MmJnMXcwakc3cnh3cFoxR2FpTjJJbFRGZDZVWXdXOWhM?=
 =?utf-8?B?aDROWjZkNHNhWnN6SVduKy9UNWxQK2JBbWFCa1RZOVV6Y1lpdmtPK3JnQU9C?=
 =?utf-8?B?OHlQTXJQTXJEeXVUNm00VHdqMEdoSndueGZqWTA2TS9OSHA5UXpuT3BHVG9C?=
 =?utf-8?B?ZFEzWHE5bFB4TkFiVzMyRXhGYy9uOHVvbUZpekFUeVlQM2ZIWnk2SHBvZUxU?=
 =?utf-8?B?OXEzVE40UE5ITFBZdEcvR29aOTV3N3I3SnlTSnNFL1NQMWtoZ2xlZ3E5YVpn?=
 =?utf-8?B?clloNGN3c3lJcHlJUmZ2U1JnbDNVTjlHdGI5bzN4T05tSTB0UHUwQ3IrOERx?=
 =?utf-8?B?eHFEMjNQWE9lRmE0L2JjdFdXKzJWMUw2Z09NU2dsSlc1RTBXdWxza25MUktJ?=
 =?utf-8?B?NjVyWXlQZlJRRlVKRWp6cWV2b3kyVk4vOVovOFVjNnU0Q0d2VDZnbXNHY1Ri?=
 =?utf-8?B?Y3YrUWhXZlltM0RWREFNazc1MlIzM2pQVGtjZTUvd0I1Q0U4eTNqeEJYRjRE?=
 =?utf-8?B?L282anJ3R2JuZmJmSC9uOVh0WXY0TUtYMVM2ZXBpak9DbnVXZTY5OWt6Mi9N?=
 =?utf-8?B?MXRUZlRkejd6K1Q2VUNsM2NjaEFtdDVhRXVEdFlvTEtmMzlaZjlqOUN1VmpW?=
 =?utf-8?B?QkpQN3E1dFhZOEw3NmtNSE5GbXFzQ1JORHZKYjlVbVJ5NW5qMFd1UT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: brBjtGFKy9NHiaPhkmVVW889b05zUpoEBTHDH6NQ/VBV0okNJY4Erd537lGDreBxSUyXTblZGtz841zZAA0KapKSwUlvk8XQqgljcMEXoThsU031CbGPvrWglqbizTitsFbuqxiyTrX8FUkh0q0+IDD1UA5VuQAdbBw4Kuii/vEona/q2TQqWH8iRjqTQKBovPMqBqxJiAFopz4WuZFHHAuYeCV5a3YYunSRpt2WlwbD9o6mmEZJgj0+LjZtmIXiTpLAGbi+UrLnoa/x27DoU0/qIszExgvDGinBgRyz/+EN0PLxmDEnwygGh3LFx+6KkUUJkkKudoMz8XUYBWYE/g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99bd41e5-55ce-49ae-3369-08df5b70f85d
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 12:34:47.0988 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: L1z0iRg2JxC2W1QWBCyRR+ZpCKXXVArltO2CAf9d2x3smTav6jL1MXn1g+Nt1lXXurLqvSVrlwEtJ+MHy4Yc+cJLAl9DUWenaTlziaXTxSI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7901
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogQW50b25pbyBRdWFydHVsbGkgPGFudG9uaW9AbWFuZGVsYml0LmNvbT4gDQpTZW50OiBX
ZWRuZXNkYXksIERlY2VtYmVyIDE2LCAyMDI2IDEyOjIxIFBNDQoNCj5IaSwNCj4NCj5PbiAxNi8x
Mi8yMDI2IDEyOjA3LCBKYWdpZWxza2ksIEplZHJ6ZWogd3JvdGU6DQo+PiBGcm9tOiBBbnRvbmlv
IFF1YXJ0dWxsaSA8YW50b25pb0BtYW5kZWxiaXQuY29tPg0KPj4gU2VudDogV2VkbmVzZGF5LCBE
ZWNlbWJlciAxNiwgMjAyNiAxMToyNCBBTQ0KPj4gDQo+Pj4gVGhlIFBNIGNvcmUgbWFya3MgdGhl
IGRldmljZSBhcyBzdXNwZW5kaW5nIGJlZm9yZSBjYWxsaW5nDQo+Pj4gaWdiX3J1bnRpbWVfc3Vz
cGVuZCgpLCB3aGljaCB0YWtlcyBSVE5MLiBBbiBSVE5MIGhvbGRlciB0aGF0IHJlc3VtZXMgdGhl
DQo+Pj4gZGV2aWNlIG1lYW53aGlsZSwgZS5nLiBldGh0b29sLCBpZ2Jfb3BlbigpIG9yIGlnYl9j
bG9zZSgpLCB3YWl0cyBmb3IgdGhlDQo+Pj4gc3VzcGVuZCB0byBlbmQsIGFuZCB0aGUgc3VzcGVu
ZCB3YWl0cyBmb3IgUlROTDogYm90aCBoYW5nLCB3aXRoIFJUTkwNCj4+PiB0YWtlbi4NCj4+Pg0K
Pj4+IFRoZSBzdXNwZW5kIHN0aWxsIG5lZWRzIFJUTkwsIGFzIGl0IGNsb3NlcyB0aGUgaW50ZXJm
YWNlIGFuZCBmcmVlcyB0aGUNCj4+PiBxdWV1ZXMuIFdoZW4gcnVudGltZSBzdXNwZW5kaW5nLCBv
bmx5IHRyeSB0byB0YWtlIGl0LCBhbmQgcmV0dXJuIC1FQlVTWQ0KPj4+IGlmIGl0J3MgdGFrZW4s
IHdoaWNoIGtlZXBzIHRoZSBkZXZpY2UgYWN0aXZlLiBSZXRyeSBmcm9tIGEgd29yayBpdGVtOg0K
Pj4+IG9uY2UgdGhlIGZhaWxlZCBzdXNwZW5kIGlzIG92ZXIsIGFuIGlkbGUgY2hlY2sgc2NoZWR1
bGVzIGEgbmV3IHN1c3BlbmQNCj4+PiBpZiB0aGUgbGluayBpcyBzdGlsbCBkb3duLg0KPj4+DQo+
Pj4gRml4ZXM6IDk0NzQ5MzNjYWYyMSAoImlnYjogY2xvc2Uvc3VzcGVuZCByYWNlIGluIG5ldGlm
X2RldmljZV9kZXRhY2giKQ0KPj4+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+Pj4gU2ln
bmVkLW9mZi1ieTogQW50b25pbyBRdWFydHVsbGkgPGFudG9uaW9AbWFuZGVsYml0LmNvbT4NCj4+
PiAtLS0NCj4+PiB2OTogdGhlIHJldHJ5IHdvcmsgd2FpdHMgZm9yIHRoZSBmYWlsZWQgc3VzcGVu
ZCBhbmQgYXNrcyBmb3IgYW4gaWRsZQ0KPj4+IGNoZWNrLCBpbnN0ZWFkIG9mIHJlc3VtaW5nIHRo
ZSBkZXZpY2UsIHdoaWNoIGNvdWxkIHdha2UgYSBkZXZpY2UNCj4+PiBzdXNwZW5kZWQgbWVhbndo
aWxlIChTYXNoaWtvKQ0KPj4+IHY4OiBtb3ZlIHRoZSBuZXcgd29yayBpdGVtIHRvIHRoZSBib3R0
b20gb2Ygc3RydWN0IGlnYl9hZGFwdGVyIChTYXNoaWtvKQ0KPj4+IHY3OiBubyBjaGFuZ2VzDQo+
Pj4gdjY6IG5ldyBwYXRjaCAoU2FzaGlrbykNCj4+Pg0KPj4+IGRyaXZlcnMvbmV0L2V0aGVybmV0
L2ludGVsL2lnYi9pZ2IuaCAgICAgIHwgIDIgKysNCj4+PiBkcml2ZXJzL25ldC9ldGhlcm5ldC9p
bnRlbC9pZ2IvaWdiX21haW4uYyB8IDI4ICsrKysrKysrKysrKysrKysrKysrKystDQo+Pj4gMiBm
aWxlcyBjaGFuZ2VkLCAyOSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+Pj4NCj4+PiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdiL2lnYi5oIGIvZHJpdmVy
cy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdiL2lnYi5oDQo+Pj4gaW5kZXggOGM5YjAyMC4uNTVjNTQy
ZiAxMDA2NDQNCj4+PiAtLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZ2IvaWdiLmgN
Cj4+PiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZ2IvaWdiLmgNCj4+PiBAQCAt
Njc2LDYgKzY3Niw4IEBAIHN0cnVjdCBpZ2JfYWRhcHRlciB7DQo+Pj4gCXN0cnVjdCB2Zl9tYWNf
ZmlsdGVyICp2Zl9tYWNfbGlzdDsNCj4+PiAJLyogbG9jayBmb3IgVkYgcmVzb3VyY2VzICovDQo+
Pj4gCXNwaW5sb2NrX3QgdmZzX2xvY2s7DQo+Pj4gKw0KPj4+ICsJc3RydWN0IHdvcmtfc3RydWN0
IHJwbV9yZXRyeV90YXNrOw0KPj4+IH07DQo+Pj4NCj4+PiAvKiBmbGFncyBjb250cm9sbGluZyBQ
VFAvMTU4OCBmdW5jdGlvbiAqLw0KPj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5l
dC9pbnRlbC9pZ2IvaWdiX21haW4uYyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYi9p
Z2JfbWFpbi5jDQo+Pj4gaW5kZXggZDRhODk3YS4uNDBhZmZlNCAxMDA2NDQNCj4+PiAtLS0gYS9k
cml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZ2IvaWdiX21haW4uYw0KPj4+ICsrKyBiL2RyaXZl
cnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYi9pZ2JfbWFpbi5jDQo+Pj4gQEAgLTExOSw2ICsxMTks
NyBAQCBzdGF0aWMgdm9pZCBpZ2Jfc2V0X3J4X21vZGUoc3RydWN0IG5ldF9kZXZpY2UgKik7DQo+
Pj4gc3RhdGljIHZvaWQgaWdiX3VwZGF0ZV9waHlfaW5mbyhzdHJ1Y3QgdGltZXJfbGlzdCAqKTsN
Cj4+PiBzdGF0aWMgdm9pZCBpZ2Jfd2F0Y2hkb2coc3RydWN0IHRpbWVyX2xpc3QgKik7DQo+Pj4g
c3RhdGljIHZvaWQgaWdiX3dhdGNoZG9nX3Rhc2soc3RydWN0IHdvcmtfc3RydWN0ICopOw0KPj4+
ICtzdGF0aWMgdm9pZCBpZ2JfcnBtX3JldHJ5X3Rhc2soc3RydWN0IHdvcmtfc3RydWN0ICopOw0K
Pj4+IHN0YXRpYyBuZXRkZXZfdHhfdCBpZ2JfeG1pdF9mcmFtZShzdHJ1Y3Qgc2tfYnVmZiAqc2ti
LCBzdHJ1Y3QgbmV0X2RldmljZSAqKTsNCj4+PiBzdGF0aWMgdm9pZCBpZ2JfZ2V0X3N0YXRzNjQo
c3RydWN0IG5ldF9kZXZpY2UgKmRldiwNCj4+PiAJCQkgICAgc3RydWN0IHJ0bmxfbGlua19zdGF0
czY0ICpzdGF0cyk7DQo+Pj4gQEAgLTM0MjYsNiArMzQyNyw3IEBAIHN0YXRpYyBpbnQgaWdiX3By
b2JlKHN0cnVjdCBwY2lfZGV2ICpwZGV2LCBjb25zdCBzdHJ1Y3QgcGNpX2RldmljZV9pZCAqZW50
KQ0KPj4+DQo+Pj4gCUlOSVRfV09SSygmYWRhcHRlci0+cmVzZXRfdGFzaywgaWdiX3Jlc2V0X3Rh
c2spOw0KPj4+IAlJTklUX1dPUksoJmFkYXB0ZXItPndhdGNoZG9nX3Rhc2ssIGlnYl93YXRjaGRv
Z190YXNrKTsNCj4+PiArCUlOSVRfV09SSygmYWRhcHRlci0+cnBtX3JldHJ5X3Rhc2ssIGlnYl9y
cG1fcmV0cnlfdGFzayk7DQo+PiANCj4+IExvb2tzIGxpa2Ugc29tZSBraW5kIG9mIHcvYSwgbm90
IGEgcHJvcGVyIGZpeC4gV2UgYXJlIGNvdmVyaW5nIHRoZQ0KPj4gZGVhZGxvY2ssIG5vdCBlbGlt
aW5hdGluZyB0aGUgY2F1c2Ugb2YgaXQuIFByb2JhYmx5IHdvdWxkIGJlIGJldHRlcg0KPj4gdG8g
aGF2ZSBwcm9wZXIgcmVmYWN0b3Igb2YgcnVudGltZV9zdXNwZW5kIGltcGxlbWVudGF0aW9uLg0K
Pj4gDQo+PiBBZGRpbmcgZGVkaWNhdGVkIHdvcmtxdWUgZm9yIGVhY2ggcG9zc2libGUgZGVhZGxv
Y2sgY2FzZSBpcyBub3QNCj4+IGEgZGlyZWN0aW9uIHdlIHdhbnQgdG8gZ28gaSBiZWxpZXZlDQo+
DQo+SSBhZ3JlZSBpdCBjYW4gYmUgb3ZlcmtpbGwgaW5kZWVkLg0KPkkgd2FzIHN0aWxsIHRyeWlu
ZyB0byBrZWVwIHRoZSBmb290cHJpbnQgbG93IGZvciBhIGZpeCwgYnV0IEkgYW0gd2l0aCANCj55
b3UgdGhhdCB0aGlzIHdvdWxkIHJlcXVpcmUgYSBwcm9wZXIgbGFyZ2VyIHJlZmFjdG9yaW5nLi4N
Cj4NCj4+IA0KPj4gV2hhdHMgdGhlIG1vdGl2YXRpb24gYmVoaW5kIHRoaXMgcGF0Y2g/IEl0IHdh
cyBhZGRlZCB0byB0aGUgc2VyaWVzDQo+PiBiZWNhdXNlIFNhc2hpa28gZmlyZWQgd2l0aCBhIHdh
cm5pbmcgZm9yIHRoaXMgYXMgYSBwcmVleGlzdGluZyBvbmUuDQo+DQo+Q29ycmVjdC4gU2FzaGlr
byBmbGFnZ2VkIGl0IGFzIHByZWV4aXN0aW5nIChJIHRoaW5rIGl0J3MgdGhlcmUgc2luY2UgdGhl
IA0KPjEwIHlvIGNvbW1pdCA5NDc0OTMzY2FmMjEpLCBidXQgc2luY2UgcGF0Y2ggMi82IGlzIGFk
ZGluZyB5ZXQgYW5vdGhlciANCj5SVE5MIGhvbGRlciwgSSB0aG91Z2h0IGl0IHdvdWxkIG1ha2Ug
c2Vuc2UgdG8gYXR0ZW1wdCBmaXhpbmcgaXQsIGJlZm9yZSANCj5yaXNraW5nIHRvIG1ha2UgaXQg
d29yc2UuDQoNClNvIGl0IHNob3VsZCBub3QgYmxvY2sgdGhlIHNlcmllcyBpbiB0aGF0IGNhc2UN
Cg0KPg0KPkFsc28sIEkgY291bGQgcmVwcm9kdWNlIHRoaXMgd2l0aCBldGh0b29sIHJ1bm5pbmcg
ZHVyaW5nIGEgcnVudGltZSANCj5zdXNwZW5kIGV2ZW50LCB0aGVyZWZvcmUgaXQncyBub3Qgc28g
dGhlb3JldGljYWwgKGFsdGhvdWdoIHdlIGhhdmUgbGl2ZWQgDQo+d2l0aCBpdCBmb3IgMTB5KS4N
Cj4NCj5XaGF0IGRvIHlvdSBzdWdnZXN0PyBTaG91bGQgd2UgZHJvcCB0aGlzIHBhdGNoIGZyb20g
dGhlIHNlcmllcyBhbmQgDQo+YXR0ZW1wdCBmaXhpbmcgdGhpcyBzcGVjaWZpYyBpc3N1ZSBzZXBh
cmF0ZWx5IGxhdGVyIG9uIGluIG5ldC1uZXh0IHdpdGggDQo+YSBwcm9wZXIgcmVmYWN0b3Jpbmc/
DQoNClRoYXQgd291bGQgYmUgdGhlIGNsZWFyZXN0IHNvbHV0aW9uIGkgYmVsaWV2ZQ0KDQo+DQo+
QWx0ZXJuYXRpdmVseSwgSSBjb3VsZCByZXdvcmsgcGF0Y2ggMSB0byBtYWtlIGlnYl9ydW50aW1l
X3N1c3BlbmQoKSANCj5yZXR1cm4gLUVCVVNZIHdoZW4gUlROTCBpcyB0YWtlbiBhbmQgbGV0IHRo
ZSBjb3JlIGF1dG8tcmVzY2hlZHVsZSANCj5hbm90aGVyIGF0dGVtcHQuDQo+V2UnZCBub3QgYmUg
Zml4aW5nIHRoZSBjb3JlIGlzc3VlIHlldCwgYnV0IGF0IGxlYXN0IHRoZSB3b3JrYXJvdW5kIGlz
IA0KPmxlc3MgaW52YXNpdmUgYW5kIHdlJ2QgYXZvaWQgdGhlIGRlYWRsb2NrLg0KPg0KPlthbmQg
dGhhbmtzIGZvciB0aGUgcmV2aWV3ISA7KV0NCg==
