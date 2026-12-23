Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8247E606A333
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 09:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=umZXY3dz;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IJT8n3m5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 41F9D40B05;
	Wed, 23 Dec 2026 09:36:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JmErC_CRxBC8; Wed, 23 Dec 2026 09:36:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ECDE340AFE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798018571;
	b=f2+XM+hUlzOkXk9Ylam9DVSC3Eayt2purBYyNenkwpTNToZOPrxIzNy2cIwvdtniNg/d
	 dibhd5HQoIowR3ycMLmxqkfxLmtjHGt6ISC/wtou+fHwFDXiy9Q1Q3kPFpxTBwHaj7WhR
	 VxBKGsRObLTt2nHkCZ1VNYCtKejuyZstmBeK4VpEexhPtTgWLPYXWbDMo/fyiV6Jr0qnt
	 /fan1LGfvbr6ecqMoQU/S/Q2V763nt/HyMX4do0N2Jn71lmNjqZMslzmSI1wtxvGtoaa5
	 QlgMRqnSx8mHbQGaGQwFu11NoqK6DKJTGhaXocdWV9YLp5AkeLqMRxqLgsS8AZSvkwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798018571;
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
	bh=F+VmrJEwsH5Y1J+QcciWJE77AKxRZrQN/PFCFux15wQ=;
	b=AsHOjqiN6oOYKrf1TCNJfTvhnwHS5DhtrT9zXaRepd3+/bt6KfWePsLuJM6zhrQtbSP6
	 lAhtin1kV0zxHhRSY69N818Q+7OXCNovgFbE8K/z0A4Zyb4vr7W3JFn5fIludhnf2ycBr
	 rg9MRswTcByBse3iC1WOErsEW+gxeLy42A+fC4D2pZCwcRAFSzaUoI9etFh1G3D12yZKZ
	 o9xUWlogcFUtPZW4lU4HbGROV2GjyTX8iu4++9fkPQPKxO8EOZcns6R7izsS4sLPJ0hj6
	 Vag7gVpIWUPxJh24NVOxi1wMcTX0heDqFHCDenLtMTaLQenmisKnqZ6u0UW2uLV/kTQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798018571;
	bh=F+VmrJEwsH5Y1J+QcciWJE77AKxRZrQN/PFCFux15wQ=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=umZXY3dzdxeVWR6kFGj547X9738qX5l/R1KxBNy5QOqzoRT6zzMEGDmAb2/bo8KuR
	 R8n5NQjbhoIUEOb0T/a5ef4wNvbZo4XPomsE8RjZQJHrQV0S0i1NEGDvH+u4zJXgEk
	 bbvRq0rBXb9MBOKx3HuSIz7gYhnQRIad1wlD7/F3XyzDopsGql5fcNaKYRlT6Ln7Ti
	 1hitHQHFPyIUT9D+DddtN2S/qNCNnsw/HTmgVMVq/VRYM62KkI4MtVVRhnzAzPTE5G
	 2sDS47aGTxpvKwvJ43aYrb7XN+E/IPBLNPsIzQMZ3U+SLqmsq74krY+qJzb0GRiQdJ
	 zOtI7m+Hw7JNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ECDE340AFE;
	Wed, 23 Dec 2026 09:36:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 48B572F5
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 09:36:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 36E8880C3D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 09:36:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B6hrBysQLXV7 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 09:36:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2F6D980A98
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.19;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=IJT8n3m5
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2F6D980A98
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 09:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798018569; x=1829554569;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=F+VmrJEwsH5Y1J+QcciWJE77AKxRZrQN/PFCFux15wQ=;
 b=IJT8n3m54CCJnb5H6QXtNw5OzprX2WpIz+vXUe+bjb0Y31XunSs59bXH
 YDw1o8Gx0Jc19mKsCoVg75awF/kBklZwrPyCNoCTNb78jU+0cIf2/jQhQ
 vKXHRIcyyDdDAAxvRg/gO3T7b8ztPtgyDfZk5pgRyd9Q2r3E+1rhH94ZL
 gyp91CmVy+9b167tYquvsNLI1a4PVr31gmnQPVvTeUOyX1bv1BYLzvqFU
 YQClP+BHqHbyEytp3qkdPCJM0mN1AYfUeismM5B0lr+Kb/IceYYJfgU2h
 6yvt2tsbst2a3X7RUGtFlNrPE/Z7mpuw9rTrnnbTgWbOYKYyNpFkVRCEf Q==;
X-CSE-ConnectionGUID: ujGb+qBtRBW/nyiZHHA8dw==
X-CSE-MsgGUID: Ckf2hNwvTnWMvibY8qP5eQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7194885"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7194885"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:36:08 -0800
X-CSE-ConnectionGUID: jrhEpnTWTICBPVBhVQQVpg==
X-CSE-MsgGUID: Qg5B38rJRiWIJqxw3g+yjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19141099"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:36:08 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 01:36:07 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 01:36:07 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 01:36:07 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by CY2PR11MB836268.namprd11.prod.outlook.com
 (2603:10b6:930:111::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 09:36:05 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 09:36:04 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>
CC: "Keller, Jacob E" <jacob.e.keller@intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net-next v2] ice: remove unused smp_mb__before_atomic() in
 ice_is_arfs_using_perfect_flow()
Thread-Topic: [PATCH net-next v2] ice: remove unused smp_mb__before_atomic()
 in ice_is_arfs_using_perfect_flow()
Thread-Index: AQHdkhrPCNc2BrCZbkO6lfxJTnzMeLdqXawQ
Date: Wed, 23 Dec 2026 09:36:04 +0000
Message-ID: <CH3PR11MB566895D740678CFADD574C4948E527A@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <179782992657.3852368.11740766563124460143@otcaix.iscas.ac.cn>
 <sashiko-outbox-281782@kernel.org>
 <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
In-Reply-To: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|CY2PR11MB836268:EE_
x-ms-office365-filtering-correlation-id: ba385078-35a4-4e13-dc35-08df60d82a53
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|38070700021|18002099003|22082099003|261009223027099003|10067099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|4143699003|56012099006|5023799004|11063799006;
x-microsoft-antispam-message-info: oR6gkGb3zjDam+ESB+daAfwUTzLt3IMF8cD57hoW41H4BuwqCMrWsUWyjfoFNWW4uhTNWACvCJeC3DKnBruQjZEyL1+0ud9By9PHPW0JaFt3eTiLpVxO6DgJbHjJA+gNpKqQWSmXN+vRpgVR+I44SipNhF5pesQaHpkR0QUXc3vMT+qgcd74MzLf7W4MLNbUn9vLOpOPnKgboeVBJpWehvOQEIXN+9eAUmyVegXLr4aBZXEAGvBWKHoygUB0hwayyBf0TXurmXoIjqs5drwfOvw9mrCArb6wTjV640NvZG7qTEtUwfcPGSrU4obIW3fGDQfp/Ov9nQT+3YdFoRHjKaTmnBzBcDHRc8svFJQoT1cg1x52giZ3YVmhue1j5+VgrHDGxN6xt3414U2uK6qVj+YHzyzKI5uR6aZvFAVpDPyXMiw7cyLNLLKTnoXbH64vtjTTk75Gb11AJxIwQ/UacxHih2PEeP3EZ9Y4eCDh6HJFIkaGV7RykQ1uGkcLbO5LPHE8JVp77w61qob+34F3InPH4g91lfv0yHt1MVu2fwCgV8Qk9iNsNqbaXieip6GTQQcgGutBRf7kM2OF6KCRodPzOrfcTFjf+CciPFkYQsSQiPejMADR+Qe3r9Qx9H5q985m/4wiZ5qgAOp9sVHKPZBiF7ZQ2iEsd/rOirbyDMzcFuTWOyGE4j+gTbtqHdsdqopPX9EdnXuyKdBJOqsDjDGPlkU4Sa/rOcmQKklpCiU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(18002099003)(22082099003)(261009223027099003)(10067099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(4143699003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?elpzR1ZocCtxMkJHWVBKYUd0Wm1ONWFvMW9aeUgrOHEzSXhKYnRUeU90RWlE?=
 =?utf-8?B?NUNmWEJ5QktoV3l2Q016bHBaYzlJM3Job3BZV0VGUHdiZW5yMklNU3UxVWJQ?=
 =?utf-8?B?cXRLOGFxcldNSW5GckdnV1BNNnlwTy9RR2U1UU5majFsQmNzQmFOVmxCdFdM?=
 =?utf-8?B?WVFKSTRpVVVSNy9NMGgxRFlCM3lETWZva3NSNy9rNmE5K2hmVmRsWjBHcE1B?=
 =?utf-8?B?NDMzSk9ibGtJaUxTWWVINzBaYnBMNUVtZ1pXMEFSV1YzTXJiRU5uYis5Mlhu?=
 =?utf-8?B?Z0cweW9uUS9rc2tZV0VGRWYrN2x4OXdqVWdFWkUrdkwxb2RhOWdkSW5taUxQ?=
 =?utf-8?B?L1hBRnFTbWFWaXNwY1N6VUVVRHJTSFdMQXlmd3FGT09mNi9vODl6NndvZDZ4?=
 =?utf-8?B?TWlEemZnZ1RxVkJIaDd5NmI5eit0T0lacm5tNXlUQzVlbElLVW1tUWV2K1pV?=
 =?utf-8?B?KzB0RVlyamE2Tk9wQm1UaFhUN2FjNUF3Zk1OSE1MOTVIekxJNkxISzAzMmli?=
 =?utf-8?B?bTMwVzBhQ3FCNld6OUdVOUxNWGQxMjZFM2p1ZWxMMnJZbXlwL1VoTjZOd3kv?=
 =?utf-8?B?U3dxNjlXRTJrQ2U3Q1YzT3pOdGwwbmVPRmx5SlNTYS9xOEhyZ1dxQU9Mb3NW?=
 =?utf-8?B?MzBnM2s2cGZJWUMzemhuYThCOFAwdE5sTDVOeXovUzZhRVY0VTNyZFpjVXJy?=
 =?utf-8?B?S3J4MXdxZlg2Rk1XTG9qdEZrNytpNktyM0hoZFVtVmZTWlZaNmlmUUFJcGpX?=
 =?utf-8?B?dUtEYVR3cEpmR1JhL2d4SURBNU4rNS8wWThac0hzckY4QVhtSlRlRThycU50?=
 =?utf-8?B?SWhrT3dmdXU4MUFQWFVBRDlhVnZZSHVpb2MrbERuODJ6bjdyTWRKZlY5Nzdk?=
 =?utf-8?B?ZGw3eEdzeXVsKzlHUEJLT1p3QjNjbXhMbGRPRlBuODlPWlhPMjBScjRkUXFP?=
 =?utf-8?B?VzRrUDNGaldSOTFVUmluZmd3SG5YV2dkeWtXdmwzWkhvNFFWS3NhNW9sbjBZ?=
 =?utf-8?B?RG9lWGVXOVV3MTVMcExsaXkxcHhTdTN6VHI3a2FRUkIrK004NHZOVVZiYzIx?=
 =?utf-8?B?TU83cVRGWDRRWTdObUVaT08rMGJpQXdBdUt4QTN3aGUyMmF1V2xJYjc3aWZp?=
 =?utf-8?B?TEZxclFrMEFzQzZnZ2JSaFJWa29SM1B2TTNIaWRyY1U1SlJST0JqUml6bG5I?=
 =?utf-8?B?QzROdUlSc1EwazVKQ0FwTFFRK1dlWjd5SGVtQWJ4SE95RjEyWmhmbENsMjJC?=
 =?utf-8?B?bW5qTUhJLzlFa205VzJFT2w4TmpabEd3SVRrQllIaHYrR0dROU84VGlqeHk5?=
 =?utf-8?B?bGc0ak5neHNBRzFBU1NjUWo4WlMvT3hmSHprUjdFYm04TzlzcUJsNVJHb3I0?=
 =?utf-8?B?VUE4b2NFL0M0cmVjU1RQK0Y0TmFrT1lxZDNIWFdVT1V2WW5pZXAzR0RWRGtS?=
 =?utf-8?B?U2lacG9qK0doMDdEZUFoT3hXTzhrMndOUUVLZnl6bWloMkQ2aHpCQWJLbVh4?=
 =?utf-8?B?V1hUZDRZSnpOWVBZbDFFanliUENhZFkvSlp4MHNXWGg0TGZHL3BCbVFRR3lG?=
 =?utf-8?B?eXRqVDR5RFBiZ1NKSWNMR082ZG1valRqVWtvTkMrUGxQNnVvY09HUjFLcHB3?=
 =?utf-8?B?bzJibkcwcUJSMmJHVERmdkh3YVFhM3lvL1NLc0dzQmNuTFVUd3lQMU5kcVhi?=
 =?utf-8?B?eGZua1VrckVVblVoUHY4emxiMHFXTGFKSGNjMExFWDFaQW9PYnJmNFpKa3FT?=
 =?utf-8?B?UjZuNklBc1ZWM3czaC9tWlhpVnVYWFZJR3RkV0JHdnJheHVDN3dialJOcmNJ?=
 =?utf-8?B?eHNTK0U5ak5lK0EwY0s3WlpVRDBRRkJCSUNTZGk0WXNCM01uaWdMcEpmNVcw?=
 =?utf-8?B?M1pQWW1zS3M2MzNUZk8zVk1mYVgwb3FvdU40cGQwRE5obmUvSFRMUFpxaURU?=
 =?utf-8?B?ZzFlZ2w4cCt6Z0FOZmxqdUFKZFpTR1Roc0xYa0xXaEJLeFRsRFdMTDdieXZD?=
 =?utf-8?B?LzJYR2pXNE9JMDM2V2pIMUVoMXl5WGk2VzdjS0FXUXJVbXpYQmZyZDlUSDlI?=
 =?utf-8?B?Sm5zYmkxc0s2Wlo3bDQ4QU5MYlJzT2FGamdaK2czNmF6Zi9mQ0libjBoRDhi?=
 =?utf-8?B?U1l4NzFiZlZnRzNDdEYzenViMUs5aEhIYmNaTmk0VUNtOUpuTllrdlRpcVFT?=
 =?utf-8?B?QWl2R1F1WUNGWGkrZzVCWDdCQ0RMVndaYXIybm9mMjB0Q3ZrOXFUVzgzWndH?=
 =?utf-8?B?NytWWGxhaXFLZElYNTlLWkw0SDM1dkViZk81ZHJsVmlLdTIzbk83c0dRT3Nu?=
 =?utf-8?B?MnFBZGZVWlhlMzBqcWQ4cHYrdkttSVd2UVVlVmRtN1RqVEd0U0RXeDVINjFX?=
 =?utf-8?Q?m6gpkmgV53Y+QQs4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: kKLto1l/u/P1jfHH9+YHQoPKZKr4MY8eq2CDZvixb6erJpe8EEFREhCUzE0UdiS7MLjG5kw81oJM7j/+sKFN3oFhzK9F0zBmr8qomahpXP/kHw/1l15Bimv7h5SKtVsw9xGxLx7pya+9zFqx2hepcwWYLQWE1wnaNyG2kryhrVwzvAFg9XR8jr8msaN4VrLBifw7dCZjnugq/4U0/8RMIbGNW2NNm4labVUFFTYtymjSajJXaYUf8RnPqReS8/kIcYt6kiBTzKo8R203gQ9X0JDU72puzRz0RtL9LnPwvnCgt6CrwyZzB53zN3M0ayRqSXb47V5xFrp6hYYn28RP6A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba385078-35a4-4e13-dc35-08df60d82a53
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 09:36:04.8804 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: luGzqpLHGYJCVqPwBbyh3j+54GjvyZW7Pg1bxLnUnPEpgTWmkvM/rrDVh26i2yM2GUR5uWEo0hTCVoVvvtpR/MU8lpY69+wVIqh7rai+eSU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY2PR11MB836268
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogWWFuZyBXYW5nIDx3YW5n
eWFuZzI1QG90Y2FpeC5pc2Nhcy5hYy5jbj4NCj4gU2VudDogVHVlc2RheSwgRGVjZW1iZXIgMjIs
IDIwMjYgMzo1NCBBTQ0KPiBUbzogTmd1eWVuLCBBbnRob255IEwgPGFudGhvbnkubC5uZ3V5ZW5A
aW50ZWwuY29tPjsgS2l0c3plbCwgUHJ6ZW15c2xhdw0KPiA8cHJ6ZW15c2xhdy5raXRzemVsQGlu
dGVsLmNvbT4NCj4gQ2M6IEtlbGxlciwgSmFjb2IgRSA8amFjb2IuZS5rZWxsZXJAaW50ZWwuY29t
PjsgaW50ZWwtd2lyZWQtDQo+IGxhbkBsaXN0cy5vc3Vvc2wub3JnOyBuZXRkZXZAdmdlci5rZXJu
ZWwub3JnOyBsaW51eC0NCj4ga2VybmVsQHZnZXIua2VybmVsLm9yZw0KPiBTdWJqZWN0OiBbUEFU
Q0ggbmV0LW5leHQgdjJdIGljZTogcmVtb3ZlIHVudXNlZCBzbXBfbWJfX2JlZm9yZV9hdG9taWMo
KQ0KPiBpbiBpY2VfaXNfYXJmc191c2luZ19wZXJmZWN0X2Zsb3coKQ0KPiANCj4gVGhlIGVhcmxp
ZXIgcGF0Y2ggcHJvcG9zZWQgcmVwbGFjaW5nIHNtcF9tYl9fYmVmb3JlX2F0b21pYygpIHdpdGgN
Cj4gc21wX3JtYigpIGluIGljZV9pc19hcmZzX3VzaW5nX3BlcmZlY3RfZmxvdygpLiBPbiBjbG9z
ZXIgaW5zcGVjdGlvbiwNCj4gaWNlX2FyZnNfdXBkYXRlX2FjdGl2ZV9mbHRyX2NudHJzKCkgdXBk
YXRlcyB0aG9zZSBjb3VudGVycyB3aXRoIHBsYWluDQo+IGF0b21pY19pbmMoKSBhbmQgYXRvbWlj
X2RlYygpIHdpdGhvdXQgYW55IHBhaXJlZCB3cml0ZSBiYXJyaWVyLCBhbmQNCj4gaWNlX2lzX2Fy
ZnNfdXNpbmdfcGVyZmVjdF9mbG93KCkgb25seSByZWFkcyBhIHNpbmdsZSBjb3VudGVyIHRocm91
Z2ggdGhlDQo+IGFkZHJlc3MtZGVwZW5kZW50IHZzaS0+YXJmc19mbHRyX2NudHJzIHBvaW50ZXIu
DQo+IA0KPiBCZWNhdXNlIGF0b21pY19yZWFkKCkgaXMgbm90IGFuIGF0b21pYyBSTVcgb3BlcmF0
aW9uLCB0aGUgZXhpc3RpbmcNCj4gc21wX21iX19iZWZvcmVfYXRvbWljKCkgaXMgYSBuby1vcCBv
biB3ZWFrbHkgb3JkZXJlZCBhcmNoaXRlY3R1cmVzLCBhbmQNCj4gcmVwbGFjaW5nIGl0IHdpdGgg
c21wX3JtYigpIHdvdWxkIGFkZCBhbiB1bnBhaXJlZCBoYXJkd2FyZSBiYXJyaWVyLg0KPiBSZW1v
dmUgdGhlIGJhcnJpZXIgYW5kIGl0cyBtaXNsZWFkaW5nIGNvbW1lbnQgaW5zdGVhZC4NCj4gDQo+
IEZvdW5kIGJ5IHN0YXRpYyBhbmFseXNpcyBhbmQgbWFudWFsIGNvZGUgcmV2aWV3LiBUaGlzIGlz
IGEgY2xlYW51cCBvbmx5DQo+IGFuZCB3YXMgbm90IHRlc3RlZCBvbiByZWFsIGhhcmR3YXJlLg0K
PiANCj4gU2lnbmVkLW9mZi1ieTogWWFuZyBXYW5nIDx3YW5neWFuZzI1QG90Y2FpeC5pc2Nhcy5h
Yy5jbj4NCj4gLS0tDQo+IENoYW5nZXMgaW4gdjI6DQo+IC0gUmVtb3ZlIHNtcF9tYl9fYmVmb3Jl
X2F0b21pYygpIGluc3RlYWQgb2YgcmVwbGFjaW5nIHdpdGggc21wX3JtYigpLg0KPiAtIEZpeCBm
dW5jdGlvbiBuYW1lIGluIHN1YmplY3QgYW5kIHRhcmdldCBuZXQtbmV4dCBhcyBjbGVhbnVwLg0K
PiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2ljZS9pY2VfYXJm
cy5jDQo+IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV9hcmZzLmMNCj4gLS0t
IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV9hcmZzLmMNCj4gKysrIGIvZHJp
dmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV9hcmZzLmMNCj4gQEAgLTM0LDggKzM0LDYg
QEANCj4gDQo+ICAJYXJmc19mbHRyX2NudHJzID0gdnNpLT5hcmZzX2ZsdHJfY250cnM7DQo+IA0K
PiAtCS8qIGFjdGl2ZSBjb3VudGVycyBjYW4gYmUgdXBkYXRlZCBieSBtdWx0aXBsZSBDUFVzICov
DQo+IC0Jc21wX21iX19iZWZvcmVfYXRvbWljKCk7DQo+ICAJc3dpdGNoIChmbG93X3R5cGUpIHsN
Cj4gIAljYXNlIElDRV9GTFRSX1BUWVBFX05PTkZfSVBWNF9VRFA6DQo+ICAJCXJldHVybiBhdG9t
aWNfcmVhZCgmYXJmc19mbHRyX2NudHJzLT5hY3RpdmVfdWRwdjRfY250KSA+DQo+IDA7DQoNCk5l
ZWRzIHRvIGJlIHRlc3RlZCwgYnV0IGNvZGUgbG9va3MgZmluZQ0KUmV2aWV3ZWQtYnk6IEFsZWtz
YW5kciBMb2t0aW9ub3YgPGFsZWtzYW5kci5sb2t0aW9ub3ZAaW50ZWwuY29tPg0K
