Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13178606A331
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4GlgEW3c;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1stzgJI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E659F82355;
	Fri, 18 Dec 2026 14:29:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bKbGgiXjWX86; Fri, 18 Dec 2026 14:29:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E428F8234A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797604195;
	b=Y+5dBXdGwxevr9EhhawMmqcTwWf/bzbfAzp10oAurkUfQ4V80CeFEjATLyUYHWx7ZllN
	 5T7oG2K4AonY0vWUKBKM0ewPJr0dYMsWu0UoBgI/FgPQPOU+FhTYNVXiwbZYsfPTvfstI
	 Cqzdunf2QHfB0663/1PB4cEb3o67BmNJmNtqQe3Y4LnofiZlc+YVBH3JSuF55z1GtQJIC
	 +bdXEiTvBhXMoDAbeiL2LRKo4JqJ8u9BZ/tT07XawqRcxz5/gYWWJ8rzFOP8nEy8Ig2KU
	 MWcPJgRVn94U2Gkb4vdLuZStcXd6RXwxu0dGQHkF8PgIeK5R4vaCyB9TyGDcV85HftA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797604195;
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
	bh=YJCfGHTSwpNpQ5f0ihVBLAmtI712xNJYUh1xdQJ98tQ=;
	b=ryyFEdJ4KRwCiRP2gOgWYCp0+UDJJpkiM9KXR+eOJR7YuP2pTE5RadbNLxeBpbwN2g5Y
	 WkoysSg00eqTDdkDDAsgGbutimecH9weDjRoquoorNeGvjTRtJIBC8Mgshp+C3HsqEq2p
	 hCPwC376e7r1so6fEAtCqigHZSRF+Zp+YpagK11p3nTUpaitb5Bhcbz5HbFwvju//UVfv
	 ndkyotKVa6XtXD5bjRaWaYMrnDQxOSMi1pCgi7dpHVkDo80EuLL1gqMRE3C2b3TkVqH51
	 YY+yTsIq2TJqVUNVSfzORLTD0jZSKOasjcFoNotq+Z062PcPGs3EXVyJjC/IOk3Ne0w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797604194;
	bh=YJCfGHTSwpNpQ5f0ihVBLAmtI712xNJYUh1xdQJ98tQ=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=4GlgEW3cfTBd7tMtdkq3O0sIwb4wYXBW34NdJio5Qayaa9VfC/55v/YV2gN8JTAKf
	 UkHUymuLrLYwCXfn3PdUPjwiQS8TpswatOMhFYyd25izIZVh6fqfuVE5W2etUz+bfQ
	 XqXD+1ashXO+T/5Dn/ASCJSuI/PEqCcpouaEpfi8uKoAhIVwR5yLpgKektfQTSwgWb
	 pmPADZeMTrgeejmWdVDxVAZbxSeiM050ZdKIlNYt1LHCbXCz8P31LRSgexaGiO/Ui0
	 hv6TH5XsnCnRiIB8mOOoPI0/YNKJ4hTuos5eRjY4J4NyHG5OozS7xyHrijoIoS1GBR
	 /OyOiyj5RvCaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E428F8234A;
	Fri, 18 Dec 2026 14:29:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A6C5F364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:29:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8CF3E60833
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:29:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3G8A-YDUCGgf for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:29:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 112ED606F3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.10
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.10;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Y1stzgJI
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 112ED606F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797604192; x=1829140192;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=YJCfGHTSwpNpQ5f0ihVBLAmtI712xNJYUh1xdQJ98tQ=;
 b=Y1stzgJIgL/znS0jVLchu/K3lChmZBjEnETcoZPVTSUXOeXnTAG/IBDG
 aDMdtkXpwXkbMu0LGP/N2wyn1i6yKhrsVXtqa8OrTAQ4bKktlmGNphZi0
 gfCMWAf5/e/iKLTiNwxCc1IWt1i9NZvqzh3HhxVTYnmfRIgjJJwAxeU/T
 8bwqIUM3AjGPTIDouoZ7kUw9nIyKEei+33SdI+BPROp59nJmNF17EGyj5
 QxDf1XfJYZJ4kBd/cyjN7BgIiSax5OENiGiq7Dik/3WqtahUidXAiAs2C
 aXbJKsy/AixCYYdILa4JHzsDATZDuWOaQZ8uAnpW5r7PGnhqnYmwTDfUO g==;
X-CSE-ConnectionGUID: MCVAdzbgTfeF0LjWSjUQ/w==
X-CSE-MsgGUID: rely5NWVQlOSP2QRuBhXvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6722722"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6722722"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:29:49 -0800
X-CSE-ConnectionGUID: S7a2v6bOS36mXBQbTUw4bA==
X-CSE-MsgGUID: AhunrUPJT7iSuVloY2aXcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18107479"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:29:49 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:29:48 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 06:29:48 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.11) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:29:48 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by PH3PPF4B53DB4B3.namprd11.prod.outlook.com (2603:10b6:518:1::d1d)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 14:29:46 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 14:29:46 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: "gaohan@iscas.ac.cn" <gaohan@iscas.ac.cn>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>, 
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Sebastian
 Basierski" <sebastianx.basierski@intel.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Han Gao
 <rabenda.cn@gmail.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH iwl-net] ixgbe: don't check FWSM.FW_VAL on X520-T2
Thread-Topic: [PATCH iwl-net] ixgbe: don't check FWSM.FW_VAL on X520-T2
Thread-Index: AQHdjabP6jMVQU4/Pk+26WDiehlBRbdi3G5A
Date: Fri, 18 Dec 2026 14:29:45 +0000
Message-ID: <PH0PR11MB59026E81CEEF01BBD3462E4CF05C2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261217-b4-ixgbe-fwsm-v1-1-b73c4a5096c9@iscas.ac.cn>
In-Reply-To: <20261217-b4-ixgbe-fwsm-v1-1-b73c4a5096c9@iscas.ac.cn>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|PH3PPF4B53DB4B3:EE_
x-ms-office365-filtering-correlation-id: 246487eb-6e7c-425f-cc2c-08df5d135d32
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|921020|38070700021|10067099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|6133799003|56012099006|11063799006;
x-microsoft-antispam-message-info: M1yZJdmU6TESVmoHYvOf7lNXWfgnBLn8Nza/NJoATLGsCc97prAhZaSNAtgIP/rD/qXgM82mg5fIB/7xo3xI3F9BNAAY7CukplOaB0hWAHWtUZ4RIskqPcfP0S9rXw46EUcsj6plFASVUj78DNJZpDU4p9Br/xjNxBksjEhslrydAUM7eJ5uQIpKrL7X3HWGOVj1yDTqvu/ka+sqVJi7S2dMiopJe5A76BbcdVo+1hXEurR8375XdMm5EhM2vWBqfjx4z5gDr++BF2mJZS68f138t2h8b5Z36WJr/hUALEgD1GmGXDZUNHvAydF8DVj2zVPVNFDQIe1rPZKIkpIU2haiZNsm/DO/IkLt6+7MdBvyOuKMJrt+2uyi5F1JfftfSxTsJGD700RgI2UUqBbQ/HUGmCoq6xefeB/6L6Qn2IUKCkJ9nZnlDGMH8z6d6B1NgT1DkEHjsRbBE4G6Hl2FaNfNJfaFHLsVSbFHAuduMTjvomAGdgXKzio7YQeIuOLGhNKF255oZEiyjYDcTCCMXO7/LWdPrag6gZd6+QHSNQHWkgltZlIXRlWj2cQT9ZDMxUIi0E2Vx4PduZoIK2wRRkKwneIFCJH7dt0Qpgvehz5godfgiAvGBoYx1Vo5vZvJvy46w1qRWt88Y9DCiNsX5R1D8W8FLRF+XmkBIiXOMpPX6hdKjoFF+GgjfJQ7E+JN
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QzdyQzFXejh1clUrdkp3MFpVS251R0J0dzNGN3JoeVBPR0R5UVBmSTFnWmIw?=
 =?utf-8?B?WU1SYzFKOXhVd1V4MWdkclMyaHhoOGVxdG9QVHUyaXM1ZTl6d1hjbTF3Vk1X?=
 =?utf-8?B?ZjF5QjNjL25ORXd5S2ZGWGlWMUVwR2FkbUpxSk5hYk9KVG9qTHNTQThlQVRX?=
 =?utf-8?B?Qnk1ditEYlJFYmEwcEMzT21NTy9zQWd0UlFUcVRuWEkvckdyS3V6U1VHVDJa?=
 =?utf-8?B?M2d6RTNtNEZGVnY5RWRFZGN0dzUxZFdWSm05M0VPc1J2VnhHWkhBKzU0Yjhy?=
 =?utf-8?B?ZHBwTUFkdXhtMSs2blY4UFdaZXhVU0EwTWdaWVIvejVTOHFYOEZSRkJrb3JD?=
 =?utf-8?B?NHlPSXlwR3Z6eUx0U3RoUElUbDdkWHVjQUNxVDRFQjM2bjVVNkdXRmdhUTR2?=
 =?utf-8?B?S25WWWN2UTZTM2hXVWg1eCtqZXZPSFpvS3NWZXpOTll4TlB5NG9HNDJRTUU0?=
 =?utf-8?B?NzB4UUhSY2FNS0ZwdThkZSs1djRyMjNzSEcvYlJUS3phSmVNbEMyVnB2WCt1?=
 =?utf-8?B?Zys4WVF3ZkFrdTI1cktBU2sxbXRCYUszaWxjeUdiT0hqbGh2SUxjZkRabld0?=
 =?utf-8?B?a3A5K0l2OUdlTkg4OEFOUGMzbGxmejdmdVZDcDk2QlJVNnozaFhYZyt2WVNY?=
 =?utf-8?B?cCthSE1tcXY0UXNzRTNPTzN4VzhCSDRVcFhydGZqa2xYdlVwREZMQlhoWEsv?=
 =?utf-8?B?UHBjazVnakNXNU1GbU1wdlp0VFgrblFOVUg5bEtLQ01iYm10NG9KZFFTZTVS?=
 =?utf-8?B?N3lVMVk3Lzl2ZmlpTUErVWs3UmVjdjhOSDB5dU1Veno3QllwU3ErbjlpRjds?=
 =?utf-8?B?eEI5ZjNNcmhtcmpiUjZINU9qVmgyUXF2RWhWRmgzdW1CVFBuUlVqMWU3L0Vt?=
 =?utf-8?B?eWdWc1dOY1EwSFFZbGdPU1FkR3BOVFNHWUFKZEEvc2c3NjhBbmM2S2h6MkUz?=
 =?utf-8?B?bm5tRUc2L1RzQ0E1UlUraFFXNDVYUERHREo2cUJwb0owYmkxbStrQzVOb0FR?=
 =?utf-8?B?elNJOUdHbElKZDA0d1o4NDVaUGlFUC9XelI1b0VCS0ZZTTZsdHQ1VmxGdWVB?=
 =?utf-8?B?WHlRbVpNd2pZUVJrMER5SzB4RVBreVYyV1k2NlNDaFo2QXNxaFdTdjlneEFq?=
 =?utf-8?B?dW53Mit2SWg1blkzdzRSVUU0ZE1QSlIwMWVYekoxNVRrSlE5SnVZdk01VHc1?=
 =?utf-8?B?VkRFY1FBanZ3bHprcm0zS2RER1pyWFgvdDk1QXAyL3YyaHR0WDRZV0FtOENI?=
 =?utf-8?B?ZXhiNTRWUjl4aitqeEtpanR3M1Q4TFErbUQwbkhoMWM1a0c3VlplV3IybktM?=
 =?utf-8?B?Vmd5UG01OStpenMybzFIUmZlVHJrNFBQZmdLeXllKy9jejBhUU5zeVVCbmRH?=
 =?utf-8?B?NjFDcXEzYjdNQ0FBUDVLbGNHclNPMFBPQWt2UklieTBmVVZFaE9DUFRGVlJ1?=
 =?utf-8?B?Nm1HRjhFcHAzSjBjcGh1Tk1PYWxRSXAvcEwyZ3VKNFo1NWF5cmZGZG84USt5?=
 =?utf-8?B?Q1lMSlNkZkNaSk0zTkhCVXMwTW91L0dLQnhGbHczcE5VaURPRmluejYwZHYx?=
 =?utf-8?B?RkZzZG81R0hDaVlYVU5NSmViR1A5UGxFZWp2Rmdva2hmWjdBVWhvbG5GY0l6?=
 =?utf-8?B?WGFGVi9MQW1zSnl6MS90WTZJR2JxalhMeEh1QXh1ZVVMT0lpeklLamZ2K0Qz?=
 =?utf-8?B?SGRtTUw0aDJVSjhNNjN2Rkd4eGJ4UVZuRXNDUWhmRDErckNPYThmZ1gyWURF?=
 =?utf-8?B?VzV6a08zSzQ4YmhGQTk1VDMxWmhRSllEV0JTWVBieFRnVTM0cCt1cUpsbHZJ?=
 =?utf-8?B?dmIzeExvckVPeFVGQmJtV0ZPNVNpamd0endKeDE4VzU4YkJjaUtCWkM3ZGpt?=
 =?utf-8?B?Z0R6bVV4eGRvc0xnZUErYXF1THVmRGIyK1hoOWV6ZFN2RnI0YkpWZzN3aXU4?=
 =?utf-8?B?OTd6eGxpM2JqakRoL05vbzYyK1I4Q3NSQmd2WlFtTzNmQmdtZTBCUmZrZ3l0?=
 =?utf-8?B?WXRDUms0ZmsvUTVtYkl6aWZEL1o5TURjaThrdWs4ZlJWU09jNTlNNjhYVUY4?=
 =?utf-8?B?OEJIdDVjZ2pnTUVGZFVEMTgzejNWZHdPYy9Sb2dWeGFiSGgvS0lGb3JVNjJQ?=
 =?utf-8?B?bit3TkN3ZCtmU21JeTRrYjJ2WlFadnNyWWJUZGxjZmpuOGl4NDBVS25WT0ZH?=
 =?utf-8?B?clBBeXFTcklrUXV0M25TR3RMQlJIS2JXUTE4NDhnaERib3FvMHArdDJjTmZv?=
 =?utf-8?B?V1BBU2h6UTAwWGJ3MC92UW5TSnJiZitGcE1lVlhid2dOTEJCaFhMSlN5dEdj?=
 =?utf-8?B?eHQyUDVOck1vdFdTTU5KRjFLM000V0RnME9UK1B4RmU3dE1TMk9Udz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CbFw7Abuo0y4X/FR5Nuv27JEbNnsHirePVTz5J4vlFHtxszXGNZqQW6yw+DDQkLUGmUNW5803CPwERnDpDZi6PbUqsjaQJG/eijZcFrUIyy7Qe8pxtd/eDfRiE11L2vDXueLCdlthxN3dP8vK/Uyg23jFySiN0EjbhxRiVvgIq/ZQUWF0oHE00qGa5T0XGG/rTD6FGmdpAUiVgt6gkxv8sZBCi3fHkFt7jfeYGjLME6yUsGXjzHngknJRjnns4t0Bq06rchWVyBGlCWUlHwjS0dr0hOzysUhftObgnjUU/wq9bzeX5hAsQwINMhs24EyW3GLR2B/64p3jfdcbOxwzQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 246487eb-6e7c-425f-cc2c-08df5d135d32
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 14:29:45.8088 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: l7xTXLNkmOYo9pyBBw2b49lfun8WmVkGdePE+Zf2nyU9Bnb5//FefwScJZXH2mAx0aP3wVUlw0Popezw0CCvxlzk5adSBOGnScZg5g5ccNk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF4B53DB4B3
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogSGFuIEdhbyB2aWEgQjQgUmVsYXkgPGRldm51bGwrZ2FvaGFuLmlzY2FzLmFjLmNuQGtl
cm5lbC5vcmc+IA0KU2VudDogV2VkbmVzZGF5LCBEZWNlbWJlciAxNiwgMjAyNiAxMDo0NSBQTQ0K
DQo+RnJvbTogSGFuIEdhbyA8Z2FvaGFuQGlzY2FzLmFjLmNuPg0KPg0KPlRoZSBYNTIwLVQyIChk
ZXZpY2UgSUQgMHgxNTFjKSBoYXMgbm8gbWFuYWdlYWJpbGl0eSBmaXJtd2FyZS4gRldTTQ0KPnJl
YWRzIDB4MDAwMDAwMDAsIHNvIGl4Z2JlX2NoZWNrX2Z3X2Vycm9yKCkgd2FybnMgZnJvbSB0aGUg
c2VydmljZSB0YXNrDQo+YWJvdXQgZXZlcnkgdHdvIHNlY29uZHMgcGVyIHBvcnQ6DQo+DQo+ICBp
eGdiZSAwMDAwOjAzOjAwLjA6IFdhcm5pbmcgZmlybXdhcmUgZXJyb3IgZGV0ZWN0ZWQgRldTTTog
MHgwMDAwMDAwMA0KPg0KPlNraXAgdGhlIEZXX1ZBTCBjaGVjayBmb3IgdGhpcyBkZXZpY2UgSUQs
IGFzIGFscmVhZHkgZG9uZSBmb3IgRTYxMC4NCj4NCj5UZXN0ZWQgb24gWDUyMC1UMiBFMTBHNDJC
VCwgUEJBIEU5NTk5MC0wMDQsIHN1YnN5c3RlbSA4MDg2OmEwMmMuDQo+DQo+Rml4ZXM6IDU5ZGQ0
NWQ1NTBjNSAoIml4Z2JlOiBmaXJtd2FyZSByZWNvdmVyeSBtb2RlIikNCj5DbG9zZXM6IGh0dHBz
Oi8vYnVnemlsbGEua2VybmVsLm9yZy9zaG93X2J1Zy5jZ2k/aWQ9MjA3NTU1DQo+Q2M6IHN0YWJs
ZUB2Z2VyLmtlcm5lbC5vcmcNCj5TaWduZWQtb2ZmLWJ5OiBIYW4gR2FvIDxnYW9oYW5AaXNjYXMu
YWMuY24+DQo+LS0tDQo+IGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2l4Z2JlL2l4Z2JlX21h
aW4uYyB8IDEwICsrKysrKysrLS0NCj4gMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwg
MiBkZWxldGlvbnMoLSkNCj4NCj5kaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50
ZWwvaXhnYmUvaXhnYmVfbWFpbi5jIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaXhnYmUv
aXhnYmVfbWFpbi5jDQo+aW5kZXggYjk0OTZmMGJlZTEzMTI0OTlmMjhjMmYzYzI0ZmNmZjlhMWU2
NmUwZC4uZDRjOGNiZGUyMjU3MjQyZWM3NWFlZTQzMTY2NmU3MDM4ZDlkZWNjYyAxMDA2NDQNCj4t
LS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9peGdiZS9peGdiZV9tYWluLmMNCj4rKysg
Yi9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9peGdiZS9peGdiZV9tYWluLmMNCj5AQCAtODYx
MCwxNSArODYxMCwyMSBAQCBzdGF0aWMgaW50IGl4Z2JlX2NoZWNrX2Z3X2FwaV9taXNtYXRjaChz
dHJ1Y3QgaXhnYmVfYWRhcHRlciAqYWRhcHRlcikNCj4gc3RhdGljIGJvb2wgaXhnYmVfY2hlY2tf
ZndfZXJyb3Ioc3RydWN0IGl4Z2JlX2FkYXB0ZXIgKmFkYXB0ZXIpDQo+IHsNCj4gCXN0cnVjdCBp
eGdiZV9odyAqaHcgPSAmYWRhcHRlci0+aHc7DQo+Kwlib29sIGNoZWNrX2Z3X3ZhbDsNCj4gCXUz
MiBmd3NtOw0KPiAJaW50IGVycjsNCj4gDQo+IAkvKiByZWFkIGZ3c20uZXh0X2Vycl9pbmQgcmVn
aXN0ZXIgYW5kIGxvZyBlcnJvcnMgKi8NCj4gCWZ3c20gPSBJWEdCRV9SRUFEX1JFRyhodywgSVhH
QkVfRldTTShodykpOw0KPiANCj4tCS8qIHNraXAgaWYgRTYxMCdzIEZXIGlzIHJlbG9hZGluZywg
d2FybmluZyBpbiB0aGF0IGNhc2UgbWF5IGJlIG1pc2xlYWRpbmcgKi8NCj4rCS8qIEU2MTAgRlcg
Y2xlYXJzIEZXX1ZBTCB3aGlsZSBpdCByZWxvYWRzLiBUaGUgWDUyMC1UMiBoYXMgbm8NCj4rCSAq
IG1hbmFnZWFiaWxpdHkgZmlybXdhcmUgdG8gc2V0IEZXX1ZBTC4NCj4rCSAqLw0KPisJY2hlY2tf
ZndfdmFsID0gaHctPm1hYy50eXBlICE9IGl4Z2JlX21hY19lNjEwICYmDQo+KwkJICAgICAgIGh3
LT5kZXZpY2VfaWQgIT0gSVhHQkVfREVWX0lEXzgyNTk5X1QzX0xPTTsNCj4rDQoNCkhpIEhhbiwN
Cg0KdGhhbmtzIGZvciB0aGUgcGF0Y2ghDQoNCmdlbmVyYWxseSBMR1RNDQoNCm9uZSBuaXQgLSB3
b3VsZCBiZSBnb29kIHRvIGhhdmUgaXQgYXMgc2VwYXJhdGUgaGVscGVyDQoNCg0KPiAJaWYgKGZ3
c20gJiBJWEdCRV9GV1NNX0VYVF9FUlJfSU5EX01BU0sgfHwNCj4tCSAgICAoIShmd3NtICYgSVhH
QkVfRldTTV9GV19WQUxfQklUKSAmJiAhKGh3LT5tYWMudHlwZSA9PSBpeGdiZV9tYWNfZTYxMCkp
KQ0KPisJICAgIChjaGVja19md192YWwgJiYgIShmd3NtICYgSVhHQkVfRldTTV9GV19WQUxfQklU
KSkpDQo+IAkJZV9kZXZfd2FybigiV2FybmluZyBmaXJtd2FyZSBlcnJvciBkZXRlY3RlZCBGV1NN
OiAweCUwOFhcbiIsDQo+IAkJCSAgIGZ3c20pOw0KPiANCj4NCj4NCg==
