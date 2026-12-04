Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFF1606A68D
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 14:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9A4KEWVE;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iUrRYc5O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 507A140DD4;
	Fri,  4 Dec 2026 14:57:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5vSP6a1JXjw1; Fri,  4 Dec 2026 14:57:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 78BCC40DDE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796396238;
	b=q/DlSvYdr0j2P7elDhFplDSJuP0DbMOpArCOf4RuN7Kq2NMmbcKMKqZkYxS0fwdO2LB/
	 +IohadnqqA2HjOUqW6fbA0cJxrs8xWDtAvM3/fdh9UOUVDJMfn6//U8bLL2QtZxjOeXUu
	 tt5v+ducLcTtV15HXSse89PdxjXOHQKBof3pidyxXM48PNvBTPmXWe4Ic/VtclHV52qrD
	 nb0fs+rY8RDwGsDA2MYGAmgboCq3FAIwUqrgqThCOm2IxoDpfWnag77eFUtzMzgwQJlhN
	 FLDp9e1eBAl2E1GsQqFu4ufYDQ6IOa/JArIGSa6KudhzRtO6/Ekz189ic5yYTHUvDdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796396238;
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
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=uSlvicaX9JZ5frsiD4j4ijF7Rmq7/7Nb9e/LYYovG5U=;
	b=CF2vumHs1X/ACTOIB3BrbtXj9DghEQ8om7B+C3sVMmQBeEiyIAsR8Tr4MS+0UWaxTF+K
	 E7oMkacsUYnA2ocawURSF1o2vqT8JL3JNQkfWIHPsqPYAbvBtIYzeTzmdbPkuNHbvzDsN
	 XpzhXEz0f3Folu/LDujBI0DdnvCbvZztpIOKz5TBhP4g4dvQEkp3zEUzZb1s6wI6y4SWr
	 yi7qXJLSIF0T1BlQkSIuxb/+Cg3j2MqFDaTLXQXN+bBHaXEtuBHxfIfgoRo87gT4N7GFn
	 v+NdRyYyNQu+SXefICz6WYn9wt0WboxzF1mjSox3gyCGeGOjvyOAF8nsrCkcYO242/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796396238;
	bh=uSlvicaX9JZ5frsiD4j4ijF7Rmq7/7Nb9e/LYYovG5U=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9A4KEWVEDbMnY4rBXXCoIOWRajtztoFk9UoDAUIKfi4L+2HLtsbEG+6YZdZwdPJgf
	 QM8FkN4nkhabu0X1957HT2boZ2R1rQLszcKwixvFMiZCWJHy7MFYT2uW273H80u37B
	 gBoR7F3F/sUtLB55/aWqUdJ04Kytaz2HxmcFVizs5m0VoKIJDzTl8ReoIizGKmBWMv
	 5RrRHNdo7s/nVqcsi9r+J2PtTygZZwEwZgRWtBm8C9Ap2ftYaPUbGlTVUTb2I9IhPR
	 RBfFWxZCVjWT3dtLx8mpTRPsUhbOJ6yZldDhZwKBQotdOQfqOjBLcOLRGOrMBWo8eb
	 RTTDekfp1SMKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 78BCC40DDE;
	Fri,  4 Dec 2026 14:57:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2BB1D932
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:57:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 11AC461BAC
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:57:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GvWU3eOjHjAo for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 14:57:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9A37361B32
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=iUrRYc5O
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9A37361B32
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796396236; x=1827932236;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=uSlvicaX9JZ5frsiD4j4ijF7Rmq7/7Nb9e/LYYovG5U=;
 b=iUrRYc5OjJQVdxbbci/6oHvKP9OOEt672VdQfDBFpE85EFcm5FbQcw7z
 DsOEqfhFq0oj1/8GW6u12Hvo5rjN62LbvbwYy5RbdFByCEcA67Io+LCFA
 Xx5JRLGzaZL4x2npiL+qI954/TLRKAa2y/7SE5DwzfVn9k2bWjgxgC62K
 8ciS3eHx16PDQdz4JVXTDzEMxbnqK7cT838YKNUaBJ31a/8y9wx3YC/pB
 1GwO1V4EebHTP3yMPN9Rl2XAchzvaCJKYm9lNkm9XXttkN7k94OaeCOog
 OA5092LlU1m4TpSHKjXKzRUUMYNePFqIq8+zOboyJbiYT/7J8LReEAv/W g==;
X-CSE-ConnectionGUID: LwOIElB8Tfqmv9Vk+Rr1Ug==
X-CSE-MsgGUID: PLuQWBAhQ0S4Sch2xlriRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5294709"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5294709"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:57:13 -0800
X-CSE-ConnectionGUID: 9Ze9GTr4S1i0b01zg4M1kQ==
X-CSE-MsgGUID: XSlBfOedQtCJKVPjvLRBqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5569665"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:57:13 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:57:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 06:57:12 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.50) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:57:12 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by IA0PR11MB7308.namprd11.prod.outlook.com
 (2603:10b6:208:436::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:56:59 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:56:59 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "pabeni@redhat.com"
 <pabeni@redhat.com>, "willemb@google.com" <willemb@google.com>,
 "donald.hunter@gmail.com" <donald.hunter@gmail.com>, "jiri@resnulli.us"
 <jiri@resnulli.us>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "davem@davemloft.net"
 <davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
 "kuba@kernel.org" <kuba@kernel.org>, "horms@kernel.org" <horms@kernel.org>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "Oros, Petr"
 <poros@redhat.com>, "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Sashiko <sashiko-bot@kernel.org>
Subject: RE: [PATCH net 1/3] ice: move only the valid VF queues on LAG reclaim
 and reset rebuild
Thread-Topic: [PATCH net 1/3] ice: move only the valid VF queues on LAG
 reclaim and reset rebuild
Thread-Index: AQHdglvDuuK1F1hkG0mWKyv8Z2+dULdM+qZw
Date: Fri, 4 Dec 2026 14:56:58 +0000
Message-ID: <CH3PR11MB5668958BC1F1DA63894FAB3969E54A2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
 <20261202124956.18277-2-przemyslaw.kitszel@intel.com>
In-Reply-To: <20261202124956.18277-2-przemyslaw.kitszel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|IA0PR11MB7308:EE_
x-ms-office365-filtering-correlation-id: 60bb049f-c4bc-4711-43c6-08df5216d8d9
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: aPpuLkk0tj8Nl7TxyLiA23G1r0QrkSSA9PiDeKLKYiqm9wsd6ZraeYlb9fGakbN+xQGLpLC4VfRSwGXq6LVVfnvdHME5gay4pG4wDnspnNjIp+XUHqj52uBlA5nakHVxi3dqKoXu5c/NskhyGITJEvTtbcmlGtLaF0eoJhjNow3v2MkbFHTdocVsr8Uzn+fQsS6e/JL/RY7iN3rzUEstYjzqtdpM76Ih2TNI5WMnc7dW7thE628Adyx4AZOBb+q6FTRc30W0NYrGIGOhulcJ9ojnu3pWZ0enWzRCv/M5ZiZDZ+e+5UA4JFdfSHmgVxy/Ci81RynJVxQrhAJnAQN9rP7JmmfdVc6wvqyYX/xUjSokn2UkXSO9W9fT8ww3QYM0FPzeOY1Q33iIGnPMt0/gvHcBJw+98ysuUECnbk3cNNJC33f/Fe+TGsTANXqFxBKte/Z08y9aizNIm4Jrm0N/K5cdxUFjI/teEtVM/GG8UntDWDyoLAsOTjbF0MEMD7JDfmD0xAgpo2FTWtSunMnGxFeW7WxhP8/x7dI2n8Bv5cqbnw3PUabHx2vYjU/frxzFDo7Stjj+xFZanww33E97ON02wOtjLmbG3NGcPMmvxnKRPIP5li2AcGBZ0dojs4Lqld/jyOc68llFHTwXnTHqICcjZqQRe8cQhxZYo6QdKEo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?eJ6gayswfiNi/j+wJp4O7TJInd3C4CXaWi+GXJeTY+kSHUH6MC0qw+9SzyJG?=
 =?us-ascii?Q?L/Zk4wOTR57ML8tljGMd6llRclkX1EeKCqttK/U3FKH9s4tiJ1+/32oXXHgQ?=
 =?us-ascii?Q?lVOD4vNIKin501QBi9i+0mkCV0nlAUUogrrnhY2bTvHu8zneJZ3Ju7sOzBGo?=
 =?us-ascii?Q?FA+Z+VyvE85HpcKlUJIVmRCjku1s3BPvM52IvPbJvJ+kIVBkB9ANZJK/wRC3?=
 =?us-ascii?Q?JcfMQ711k24/GTiUsaa3p6hEB7Q+/kMglYMepx58sRny4BKI5uyrF7HVGlxS?=
 =?us-ascii?Q?zZuwROPbDw+Xo1t3/eW7htrR//SN8vhWBjSwI1/Z6ulSuIzBqxEfTtTxPNHw?=
 =?us-ascii?Q?AYn0HnDv/PGSrqidld48piNGEkQAirGRTnctzkkowgsA+UkGipyemfrp9x4w?=
 =?us-ascii?Q?Bo/OzStaVqYXUuumDZ6WEpo0WLnjXFcXs2H6uneQ+hC3lt8nOZxUSZ+KUcm/?=
 =?us-ascii?Q?JY1mQ+rPQHPHZpsn75wjlcDDGiJXw4ZV1/0V0r1VCTBzZYaa1Pvw5+esO7Wn?=
 =?us-ascii?Q?xM2tISP8gutjauR7kAAHaJrjPo+H5/bUf0UwljRZY9rYIAxsOaKPOQ9Q96/O?=
 =?us-ascii?Q?BGfFfGzFX8WashjYEa3M+Z5eoYmfVkLVMAPP3f3r70wq9hanrBWGSWvG1o+p?=
 =?us-ascii?Q?nv/iIeWc85yvmwSiwZ9OaRrwPuxfwhp1azWT5oppFSZ9WKG7Z2oLZ95PBUKj?=
 =?us-ascii?Q?ZlgM3UonXDX4gr9yDLMw8b4BneeElw27bwDE8NkhkO0zdFmKcn5n/bcn/tlQ?=
 =?us-ascii?Q?w1O4Fqr5JvZTiwzx0LdhYbEcQLrxkqD5t4E8AJ/nDPkF+KZjfbeufVCNqSvV?=
 =?us-ascii?Q?PcnBTjiElcMkoiOVvLV7HF60ij8dhhfHdkdHpQRKhstn4F/2o4yI6t9mUDXZ?=
 =?us-ascii?Q?ebOzF3SXORxjyfTw/pccUwOHULkYNdRKHhsJjoospkLm3yc8X9QRiPW8FDch?=
 =?us-ascii?Q?Tm+0L3EXT/WxYNRtbapnMv68qCrzxXR5e3S163PJvGGdrHpyVjHXCDJ+seHc?=
 =?us-ascii?Q?WmB5CTbClhczlecZc/bsZBJ6agEasPPK7jpPcBes9PEgedeSE6WyCS8KNdzq?=
 =?us-ascii?Q?6FM+q8CaaV7gm+1mF9JCWcdjoToj/fkRSBgAzm4AJR/J/tNOi8rJjxde6PiU?=
 =?us-ascii?Q?jt1SByOdeqxtMS9z5VYz+UwVqlJ6s2YejCffVbyVMdVeFkrSKHz0t75d/SO+?=
 =?us-ascii?Q?CcH4PumIfHJ54ZPil9D1HxbzROEe/qF+c/+r4NWwsnxQTPKt7s3OvQywFaqe?=
 =?us-ascii?Q?Vguvoa7EsSkR6c81rul02trJPWckJIENLiEXWVtG1buXNOaysG73cYRkjdey?=
 =?us-ascii?Q?OcYly8PLj8EnJlcPCe5i2wtnJLTQ8M6FKXw7QmipIbYfnES/GSb7qWUzgcEf?=
 =?us-ascii?Q?BFsLMWl7YY2zVjwbSChu2efRCyG+r4UA+zo7E+gTmULOoy5h0KqRoiprh0m+?=
 =?us-ascii?Q?sRxNnOvudxk11Hpon+PNZSi16+cFevZVg3oIWJhiYqTy221FJXRB8iY+Oo7y?=
 =?us-ascii?Q?KPbYN0Jfk+nbwIqkyqm4P8sMUsrHOB1JVXNtgWxKYzMSAXZg5x7eOXDsESfr?=
 =?us-ascii?Q?/CXmQYPPg7P+xr/aidRuJxD9XsGlvRZCc90ipboWOdZqSb9gjc+eSwlybl9C?=
 =?us-ascii?Q?dx5gIW15D9P7UtNQ7O/l55nDqROSap5PpykL0T0GrTuVHS5HNTMLjsm31igc?=
 =?us-ascii?Q?H2znvtRUKhCz0vhevtC/Rcaffr4wqthh14Ms9BwFAjF/x8Zcz5n6R9L+gaQt?=
 =?us-ascii?Q?CdpVEPr9Xg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MYqDFvjU4lL2GIHnG/UIvKfMpus7Ord2U7ptK2sz5giv3gfo/hrua4GBPcHPR3QJ+0Okn4ZVH+7gVE7TNSRFno5zAxRTpiTMvmf5/s57db/utqQEhknNNLE6YYEDw3lia+MtuPJYAHLsCScIOHgmjfLaWcg9ZmfWmNSLK81qs0BhKs9MK+eH6DDfmQ/4eofjm8EmmCrRVq0Lnf3/h+tJhyD6l5vDyxqgCkCpP3VPtBdI0OS3lEToztR0ssZcPYQ2jimP3s8Mc/k/7JzSDvj0rZeKLf/A2orGSLS0t2q5vY+FHqVucPsIXY9hUqt6qAtCYF64911EFWs9bOLfwR7ORw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60bb049f-c4bc-4711-43c6-08df5216d8d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 14:56:58.9778 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lOTaB3FAVSNQIcKHDVXQJ1cwrAJgMoVh07C1lUCpAaHsmlEvsxB1DvTwLZIz2rI13uLu3wZD16Ra4gw9B9dGayjEKp1pu3WqM0nTpPZyqAI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7308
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> Sent: Wednesday, December 2, 2026 1:48 PM
> To: netdev@vger.kernel.org; pabeni@redhat.com; willemb@google.com;
> donald.hunter@gmail.com; jiri@resnulli.us
> Cc: intel-wired-lan@lists.osuosl.org; Nguyen, Anthony L
> <anthony.l.nguyen@intel.com>; davem@davemloft.net; edumazet@kernel.org;
> kuba@kernel.org; horms@kernel.org; andrew+netdev@lunn.ch; Oros, Petr
> <poros@redhat.com>; Kitszel, Przemyslaw <przemyslaw.kitszel@intel.com>;
> Sashiko <sashiko-bot@kernel.org>
> Subject: [PATCH net 1/3] ice: move only the valid VF queues on LAG
> reclaim and reset rebuild
>=20
> ice_lag_reclaim_vf_tc() and ice_lag_move_vf_nodes_tc_sync() pass the
> number of queue contexts to ice_aq_cfg_lan_txq(), but
> ice_lag_qbuf_recfg() fills the buffer only with the queues that have a
> valid TEID and queue handle, fewer when a VF uses fewer queues than it
> has. The command then also gets the zeroed entries from the end of the
> buffer, which are not queues of that VF. Pass the count of valid queues
> returned by ice_lag_qbuf_recfg(), as ice_lag_move_vf_node_tc() already
> does.
>=20
> Fixes: 1e0f9881ef79 ("ice: Flesh out implementation of support for SRIOV
> on bonded interface")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes:
> https://lore.kernel.org/netdev/179555745171.3135.7481127088391251734@ker
> nel.org
> Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> ---
>  drivers/net/ethernet/intel/ice/ice_lag.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c
> b/drivers/net/ethernet/intel/ice/ice_lag.c
> index 08a17ded0ad5..ceac5e7ded2a 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lag.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lag.c
> @@ -1277,7 +1277,7 @@ ice_lag_reclaim_vf_tc(struct ice_lag *lag, struct
> ice_hw *src_hw, u16 vsi_num,
>  		goto reclaim_none;
>  	}
>=20
> -	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, numq,
> +	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, valq,
>  			       src_hw->port_info->lport, hw->port_info-
> >lport,
>  			       ICE_AQC_Q_CFG_TC_CHNG, NULL)) {
>  		dev_warn(dev, "Failure to configure queues for LAG
> failover\n"); @@ -2495,7 +2495,7 @@ ice_lag_move_vf_nodes_tc_sync(struct
> ice_lag *lag, struct ice_hw *dest_hw,
>  		goto sync_none;
>  	}
>=20
> -	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, numq, hw->port_info-
> >lport,
> +	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, valq,
> +hw->port_info->lport,
>  			       dest_hw->port_info->lport,
>  			       ICE_AQC_Q_CFG_TC_CHNG, NULL)) {
>  		dev_warn(dev, "Failure to configure queues for LAG reset
> rebuild\n");
> --
> 2.51.1

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
