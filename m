Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10BC606A33C
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 23:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=g9tgSbAL;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gIHobiuW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9FDBB40A92;
	Wed, 16 Dec 2026 23:23:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9lgDB_aDyZV8; Wed, 16 Dec 2026 23:23:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DEC3F40B06
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797463415;
	b=oFib3EcEJytgqauc7/GORatfUeVcf14GK8iK9hAAF8ikLX0+sOr14e83vhIbx5nw9916
	 f94B5ZgBgC5UZWcB3ApigQ5qBpknuAgYP5GpVTiiCenKg0B7kfTx9X26WIwPb5kV+kwAA
	 bG0xqG8+7wMH9ASUsB9wcrCCLSXBhPxsSJflEVXGcbkPUYDfR1jzlpjhq9zGAHl9+sKoW
	 RpnEPcZVC/nZcSO17ISjVcSTsosBPMaO4qWg3EZ+AonG7+3ut3nRuk/wkMMxXs+sKMW1d
	 ImMYbkjXsz+5DkbPLlLqnD/yF3ci/7eZ0Ik+1BMNf5HX5ls1xA+5YQGHJURC4iylqjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797463415;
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
	bh=rBTI3mkYwpOAyrGlNVnFo2/TXiNR7WlWjLPd6dRPlZQ=;
	b=L990RNs0OHRs+FtHzlXfHn2Wp6uP08VMLIn510NDI/TFPBakZgxlEzvZ+hiRk5yx5vqm
	 jkobFxTQhf5ZmS1S3EFTMNGtif+KM2fGmCyptLX/z7yasfx8z4RZmDcmWzuk53ZcpXZeY
	 IjMek5g+wxg4GWWed0tOqsSxIsTn0igF6E6QET5/+hzQ7DPtLd33Zj+d8iyKzMnGSt/fP
	 4zCk6JmehKft9arDkkw53iAdAfPiah+94vxQt9FGdyIRhKh8ErQ4sFfpajHoPn5B+JzSc
	 azp8ZEfwdfE1sILINbUVTGrg8xrZPRIKaISCmQz8PykdQrd8vzodE2YB0oW9wgMBvtg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797463414;
	bh=rBTI3mkYwpOAyrGlNVnFo2/TXiNR7WlWjLPd6dRPlZQ=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g9tgSbAL/Rj8POAglaxCBB9n8CPkUrC/gQQmBZUF6jYkSBFkORtKXW29CVfJSnhdK
	 IMp2iTXg3BkET2wLFzm23IwhgjfV59iy+6HVRxjWc7wLgfwYLmbd7SDBbBD2TUJKmO
	 zZK0c9x9CnjJuH700rkm0fb70vig7J0Hqd2N8QJ7ZDgFRDLyyFzAL1gBAU74jcSQlN
	 n+akIRlgKpQ++Gnnc9rzM7/MWoS3+bb/jQ7RjEnCul/t/eXBHPwMBTXkWHDFMn7z9i
	 LUXqELXdfyHdozA1I0ewbUcG+Ofc0cYei/9Mj0K0HOkln+zXkx9bB+zlgBM2K59wAc
	 dWyvEl/qjyQ+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DEC3F40B06;
	Wed, 16 Dec 2026 23:23:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B71CF3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 23:23:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 717F560B42
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 23:23:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dYq2mP57BjgS for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 23:23:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CFB66064E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=alexander.nowlin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=gIHobiuW
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7CFB66064E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 23:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797463412; x=1828999412;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=rBTI3mkYwpOAyrGlNVnFo2/TXiNR7WlWjLPd6dRPlZQ=;
 b=gIHobiuW+HI1jws74OMajropttUFc1s/z+mPIzkwVOR3xWemLj04Blgu
 Q6B71GwK8F3EzQgxNVBVBCzmv/lP+EmV8WcrHlikt0rgcErjcSzi+VwiQ
 uMLQqrLKHSak65LTTl+cJwNvOphZZyhE+XxKo2+iGVmBDU3rr9mjvNhMn
 m/71ASjLO0/NgoTc4GOS1gfk1xmEfe+JBOJyWXGL1xbnmobQa2V1FHzXu
 dDZnYDIEVr0qtWL52zB6adUWMPojEEzOuOYfndrAaLEw/7lqiYy049g8k
 nRXON32yxndroglJjDskyBryzT6LYpF2Zaq8Bbkzg09Oe4jnkIfPYaOjs g==;
X-CSE-ConnectionGUID: TDC9JLJsRC+/kHsqjc842w==
X-CSE-MsgGUID: wKvulO2xRtW27HufYsOXIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6489800"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6489800"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 15:23:31 -0800
X-CSE-ConnectionGUID: hk4lzkijTuykOp5tAhbdTg==
X-CSE-MsgGUID: PzjymT5OQjm7flr003whiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17581103"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 15:23:31 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:23:30 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 15:23:30 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.42) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:23:29 -0800
Received: from LV1PR11MB8790.namprd11.prod.outlook.com (2603:10b6:408:2b1::16)
 by CO1PR11MB4881.namprd11.prod.outlook.com (2603:10b6:303:91::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 23:23:27 +0000
Received: from LV1PR11MB8790.namprd11.prod.outlook.com
 ([fe80::27cb:7a60:19bb:584a]) by LV1PR11MB8790.namprd11.prod.outlook.com
 ([fe80::27cb:7a60:19bb:584a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 23:23:26 +0000
From: "Nowlin, Alexander" <alexander.nowlin@intel.com>
To: "zac.parker@parcosta.com" <zac.parker@parcosta.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH iwl-net] ixgbe: fix swapped addr and devad in
 ixgbe_mii_bus_read_c45()
Thread-Topic: [PATCH iwl-net] ixgbe: fix swapped addr and devad in
 ixgbe_mii_bus_read_c45()
Thread-Index: AQHdaxojkCMQ12pY0EKWCj154KCgPLdgkoNw
Date: Wed, 16 Dec 2026 23:23:25 +0000
Message-ID: <LV1PR11MB8790C0C51F6863C405FB01F7905E2@LV1PR11MB8790.namprd11.prod.outlook.com>
References: <20261029-ixgbe-c45-fix-v1-1-7eb38075a3d1@parcosta.com>
In-Reply-To: <20261029-ixgbe-c45-fix-v1-1-7eb38075a3d1@parcosta.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV1PR11MB8790:EE_|CO1PR11MB4881:EE_
x-ms-office365-filtering-correlation-id: 0338e28e-d653-4e89-18b3-08df5bcb95dc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|18002099003|22082099003|921020|38070700021|10067099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261021123027099003|6133799003|11063799006|56012099006|5023799004|3023799007;
x-microsoft-antispam-message-info: KwEvjEJ2v4i4eiD11QkL7/ultVMbSD8QPrMEFYWK6qpFMKRp/1GbUZMOECkJGNcMUVl7wsPU8rWKB8uTCGKJxGCJ8AQcRlwuQlloi7gO4zjDoaxn37XwNSqKtQfXEFtnBRHDtaTWVGp0rB7DkEMg+47XbhZR4apX41EFbJnCbsklaqFZegrHZifzfhdfhc01DMKIgqYzgh1PP1SH+sza1VG5AutmOHZe/tCJW0FZaM6jM/8PXesdODu/yntGZKzx6EIUxiKNNEZp6iewuOq23ffLXa6Rtp+1D7oNCH6/UaqNRw5xT9suuZXiJz6fXizciZwC5WvhI8/Rs6eu1HdxlKFRR8qj8aINOeD/643Jb02urelnQRBYq3m4A0mwBCKLNkew2nCYw8l/QO5zh0KTcSTLBrT8ytJ2+T04hGMOQ4T6rILDgUyfwS0qs4uIjBjfN/KtjGPn+rTbRX8Sz+cQaXF8ICa6W6G/NZhsER6BfF2l9+N9ss6H8IMw/3oeXPvpLx/oBJfgXl76tDL45c7mZudCk2PIWs5CGL3Ij1Y32DgXagbDUntl5n+thNovExJajW/QiB/GkiJH2vj1IXbplRL5t+d2Thg46APJt3WY92alo+BuVt9rKvf6uau2aa/HElwOlXJTIGcie8K/uCIaDSJQc/12PHyf4ARjH4ljAXDpDrM3le24GDUU7sZZmhrX2EKeYdgimk6q30uCuo6/Y+rzWvJbldQTLpgfzOs5sQ5YtCKWpx9tbv2YvXKKk4lq
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV1PR11MB8790.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(18002099003)(22082099003)(921020)(38070700021)(10067099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261021123027099003)(6133799003)(11063799006)(56012099006)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Q0xNS1d0OUFuQjVOWE95SDRkZVVVRVl4TVlEV0FPeGljczQyU3lwYVJXZDMv?=
 =?utf-8?B?ODl0Z0tOcWdOZVNZVHFNd1E1MjBlcWdISnN3MFBIcGt3UVpIMDJsMmRJZjNk?=
 =?utf-8?B?RHdONG45Y20rYkNTa0hUQ1cyRElTeGZKanRmR1BrKzBkcXZtQ3hEWWdFVlZS?=
 =?utf-8?B?MDBaVzI3YXFpamUxbWZXOGNJMkJsYTdOeEU2dHUrTjNUNWlrMVo1OW5uYmZ1?=
 =?utf-8?B?OHdOWittNnRzcDl0MzM0ZFY0MEsxbUQrOWFUazdZek1OVE9KWTR3WFY1aU1F?=
 =?utf-8?B?blRzZ3JGeWFsU3hXdUdtSzhMcDdja1c2ZUg3M2wrdnF0b3V1b2tUR2x3byt1?=
 =?utf-8?B?KzdvSzc0dUpGRTlxL2p3cStqTjA5dmlIWUV4UmtPd2o0YW1tR1YrZ0w4Y2lI?=
 =?utf-8?B?SUl6ckNwY0NENTdmQ2g2MVlTNEUvN2Z0Wis3dUVPM0pxdFhmYjU3VTdSMEJ2?=
 =?utf-8?B?WS8xTkVyN2VSOGJmeUZrOWM4R0E2cXBvdUlyU0Jod2ZJeGtyQjIyem4xNVN0?=
 =?utf-8?B?aTErNzZWZ2NpUWFRbFpVSlFXcWk2Yk5nUEhrNG1WenhLdnlPaTkvMGN2YXND?=
 =?utf-8?B?WmN4cEhKdGRkVjZxdUdyRm9ZZVJhNWlGMUorbUJzeGkvZ09YeFFzOGkxaEdi?=
 =?utf-8?B?WVhMdGt6dVN0UGY2UHZlTHV0enF0dmdqQllkUTRxN2FMcXc5dXdUQUJoYm91?=
 =?utf-8?B?ak5LTFJEOGJwVmNTS2liMTdqempvMHVhQ2kzZkYyV2tSVmtiRmNmMlE2a2lB?=
 =?utf-8?B?Ymx2ZFRxRG1HNnRldGJaMnFkV2U0SVh1UFRwRDRVSHFIMWVLZGMxdnN6Ky9k?=
 =?utf-8?B?Q2hHckNvVWJobUFBY2MrKzFEWHZ3UndaTHplQVM4eTMvczJnYWtLYmJVbmtk?=
 =?utf-8?B?OWlDV0Rvb3NMdmJ2cjRLNkZISUk4citpR0lXYUdscVp2R1F0dEg1ZnFORmxu?=
 =?utf-8?B?QVFtMGxsSFdybWRudmJ5MG52dFVLbFA1c2J6bDQ5Z1N0V3Y3QXVXK1ZXaGxG?=
 =?utf-8?B?UGhDSmxmK3dtOTFieElPb1B5bHg4dTl5QzlzNXk2RXhhWjdFbzVSYlJsSTZG?=
 =?utf-8?B?bytURE4wM095K0FETUJXSnpaZjhBVStQd2FOSjZ4WE1TVmdMSFdVd1padW0y?=
 =?utf-8?B?ZWszcloybHRrbHlRK1lHOWdCWmN1WG00Z2VwOVovKzJ1RjY2NGtEemZ2QVAw?=
 =?utf-8?B?UXRsbGtoUzV2UnpLem95YWo0MnRJNGV1M1RYSThoRnRwZEFhMERzeklTYjZY?=
 =?utf-8?B?dko5WjlhQS9qVCttdzZPWVBKdGl1UG1PWUZ0dUFiUWVwZ3VjOUVIWSswZWFK?=
 =?utf-8?B?cDJtN0pjNUJFTHliTU9ka3hnRi95eGdtdVYzQnk3KzQ1c3hZWmxjOVBBT0k0?=
 =?utf-8?B?QXkvM3lLSGhCSWN6WjFwVGZjTU9DVU5lUjFlY25zYlZQaU93cllYNzEzSjNX?=
 =?utf-8?B?YkJiRENZOHBvdk9MamtJUHhwN2VvNU1WaDdnNGVTVnZyTG1sU3orOXFkYXov?=
 =?utf-8?B?bmhLNTB4aDBuQzRuenBrblJ0T3lRYUcyc25NdW82ZlcyQ3U2YTMzTjVDNVoy?=
 =?utf-8?B?cUZxbDVMN3BUZVVvWEUxbFpVOUdFUHBkeEg2dXFlRGNHV3FOVXJxYmJtbEs3?=
 =?utf-8?B?TURGZUVvT3dMdVFrZ1p0RFVSTlEzRDZiUWU1aDJsdEdDeGdOaTUvL0NaMUJD?=
 =?utf-8?B?U0pwczhneVFnRndzSXRBRFNwbnpqNjZwejVFK1hvWGFkUWtDcGlWQ1dNWTND?=
 =?utf-8?B?SDZPa01tNTc0ZDVwNHh5bXhud1llYkVOdFVERHZ5MHBQeWJ1YTYxc2dMNy9O?=
 =?utf-8?B?djh3ZjlibXZqL2RsemdTY0dZNXNvSFJrS2MyWEluUGhXRnRNTkRER3JQLzk3?=
 =?utf-8?B?OS9ROEhoUmxYWGtMQVMzMmluQ2ZLVmZkM2VFVHltQi9oWXZOTEgyNG5BNEto?=
 =?utf-8?B?NnpRVVBJUzdRUENyaE45U1ppdGJOSkoyUFNUNTZyNnFGcEx5STNXK3FKSy9P?=
 =?utf-8?B?ais0NjJTQkcxOU1VbEtULy82WEE3VkdrRUUyMkZBNEtDeGMxTm44b2pneTZZ?=
 =?utf-8?B?bjVUMVJINHZ0ellVb1EyUWZpWFluci81bXlERDJ1eVA2d1BEMWIrKzZzZVpT?=
 =?utf-8?B?UU9RUUs5ZnlhT2FsWC9WakpjQWF0Zm5BNVY3MXh5TG54NDhtYkVMQnZXNkkz?=
 =?utf-8?B?a0t5UU1jRGlwQlIxWm1GN2ZFUjhpWkRnWnQvQzlUVXc3S3hmcSt6WFFhT2Vv?=
 =?utf-8?B?cEplT25YMDdFcXZFY09VQnRJN09qblFrU0M0dmxVRXBDc0pEd3l5ZW4zalRC?=
 =?utf-8?B?MzF2WGZOdHZsMVp2c0lLUnVvaGFTbzFxRHp2UzJ4YnVpRjlXZUt5UT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CXM/9XebTP/fnLYMH9c2eDbG0ub4Ed88VIWQ1smVM0v2Yi1D/SRUfMNn+bNH7HPLUKYxDnQ4O+4vk8gUBL+ibWgvLOFZP47OlMQ/S+NuyIup+KLFK/PSF+eEJqu851Av1qR0EH7WMPoBQ4Mbl90BpEtvEx+3uqEQEUsKI6A6WkU3HIYSIXOyTyw+1sCpIy0AWWHlPI7HszcnZdYzNdEWexH+GRkp5f2dZK7E9b0Yf9rP4eC/vthXHExMgt16jQzKlTtbk8ig3dGE1cwPi8K/tRTX/l+fyko/tytPRzbEmYrS8BaOTH2p+mlc6KHW3CeLSKKSS9BAsQeySJTc2+Bqcg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV1PR11MB8790.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0338e28e-d653-4e89-18b3-08df5bcb95dc
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 23:23:26.0551 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +aUfVsXXG1bWhOCl3u4OSl3lhjz7MVrXb4GqRAdTp5zsWLuLMJFta1a16vq9UtPD0I13veFAGHIWr2iqtaED4+ErQoqzoyu5kTlCY7kxLpY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4881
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

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBaYWMgUGFya2VyIHZpYSBCNCBS
ZWxheSA8ZGV2bnVsbCt6YWMucGFya2VyLnBhcmNvc3RhLmNvbUBrZXJuZWwub3JnPiANCj4gU2Vu
dDogVGh1cnNkYXksIE9jdG9iZXIgMjksIDIwMjYgNjoxMiBQTQ0KPiBUbzogTmd1eWVuLCBBbnRo
b255IEwgPGFudGhvbnkubC5uZ3V5ZW5AaW50ZWwuY29tPjsgS2l0c3plbCwgUHJ6ZW15c2xhdyA8
cHJ6ZW15c2xhdy5raXRzemVsQGludGVsLmNvbT47IEFuZHJldyBMdW5uIDxhbmRyZXcrbmV0ZGV2
QGx1bm4uY2g+OyBEYXZpZCBTLiBNaWxsZXIgPGRhdmVtQGRhdmVtbG9mdC5uZXQ+OyBFcmljIER1
bWF6ZXQgPGVkdW1hemV0QGtlcm5lbC5vcmc+OyBKYWt1YiBLaWNpbnNraSA8a3ViYUBrZXJuZWwu
b3JnPjsgUGFvbG8gQWJlbmkgPHBhYmVuaUByZWRoYXQuY29tPg0KPiBDYzogaW50ZWwtd2lyZWQt
bGFuQGxpc3RzLm9zdW9zbC5vcmc7IG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc7IGxpbnV4LWtlcm5l
bEB2Z2VyLmtlcm5lbC5vcmc7IFphYyBQYXJrZXIgPHphYy5wYXJrZXJAcGFyY29zdGEuY29tPg0K
PiBTdWJqZWN0OiBbUEFUQ0ggaXdsLW5ldF0gaXhnYmU6IGZpeCBzd2FwcGVkIGFkZHIgYW5kIGRl
dmFkIGluIGl4Z2JlX21paV9idXNfcmVhZF9jNDUoKQ0KPiANCj4gRnJvbTogWmFjIFBhcmtlciA8
emFjLnBhcmtlckBwYXJjb3N0YS5jb20+DQo+IA0KPiBUaGUgTURJTyBjb3JlIGNhbGxzIHRoZSBy
ZWFkX2M0NSBvcCBvZiBhIHN0cnVjdCBtaWlfYnVzIGFzIChidXMsIGFkZHIsIGRldm51bSwgcmVn
bnVtKSwgYnV0IGl4Z2JlX21paV9idXNfcmVhZF9jNDUoKSBkZWNsYXJlcyBpdHMgcGFyYW1ldGVy
cyBhcyAoYnVzLCBkZXZhZCwgYWRkciwgcmVnbnVtKS4gVGhlIFBIWSBhZGRyZXNzIGFuZCB0aGUg
TU1EIGFyZSA+IHRoZXJlZm9yZSBzd2FwcGVkIG9uIGV2ZXJ5IGNsYXVzZSA0NSByZWFkIHRocm91
Z2ggdGhlIGl4Z2JlIE1ESU8gYnVzLiBGb3IgZXhhbXBsZSwgYSBjbGF1c2UgNDUgU0lPQ0dNSUlS
RUcgcmVhZCBvZiByZWdpc3RlciAxRS5DODIwIG9uIFBIWSAwIChHbG9iYWwgVGhlcm1hbCBTdGF0
dXMgMSwgdGhlIFg1NTAganVuY3Rpb24gdGVtcGVyYXR1cmUpIGlzIGlzc3VlZCB0byBQSFkgMzAs
IE1NRCAwIGFuZCByZXR1cm5zIDAuIGl4Z2JlX21paV9idXNfd3JpdGVfYzQ1KCkgYW5kIHRoZSBY
NTUwRU1fYSB2YXJpYW50cyBhbHJlYWR5IHVzZSB0aGUgb3JkZXIgdGhlIGNvcmUgZXhwZWN0cy4N
Cj4gDQo+IFRoZSBnZW5lcmljIG9wcyBhcmUgcmVnaXN0ZXJlZCBmb3IgZXZlcnkgaXhnYmUgZGV2
aWNlIGV4Y2VwdCBYNTUwRU1fYSwgc28gY2xhdXNlIDQ1IFNJT0NHTUlJUkVHIHJlcXVlc3RzIG9u
IDgyNTk5LCBYNTQwIGFuZCBYNTUwIGRldmljZXMgYXJlIGFmZmVjdGVkLiBUaGUgZHJpdmVyJ3Mg
b3duIFBIWSBhY2Nlc3NlcyBnbyB0aHJvdWdoIGh3LT5waHkub3BzLnJlYWRfcmVnIHJhdGhlciB0
aGFuIHRoZSBNRElPIGJ1cywgd2hpY2ggaXMgbGlrZWx5IHdoeSB0aGlzIHdlbnQgdW5ub3RpY2Vk
Lg0KPiANCj4gRml4IHRoZSBwYXJhbWV0ZXIgb3JkZXIgdG8gbWF0Y2ggdGhlIG1paV9idXMgcmVh
ZF9jNDUgcHJvdG90eXBlLg0KPiANCj4gVGhlIGJ1ZyB3YXMgZm91bmQgYnkgYW4gQUkgY29kaW5n
IGFzc2lzdGFudCAoQ2xhdWRlIE9wdXMgNS41KSB3aGlsZSByZWFkaW5nIHRoZSBqdW5jdGlvbiB0
ZW1wZXJhdHVyZSBvZiBhbiBJbnRlbCBYNTUwLVQyICg4MDg2OjE1NjMsIE5WTQ0KPiAxOS41LjEy
KSBmcm9tIHVzZXIgc3BhY2Ugb24gYSBQcm94bW94IDcuMC4xNC1iYXNlZCBrZXJuZWwuIEEgY2xh
dXNlIDQ1IFNJT0NHTUlJUkVHIHJlYWQgb2YgcmVnaXN0ZXIgMS4yIG9uIFBIWSAwIHJldHVybnMg
MCwgd2hpbGUgdGhlIHNhbWUgcmVxdWVzdCB3aXRoIHRoZSBQSFkgYWRkcmVzcyBhbmQgdGhlIE1N
RCBkZWxpYmVyYXRlbHkgZXhjaGFuZ2VkID4gcmV0dXJucyB0aGUgZXhwZWN0ZWQgUEhZIGlkZW50
aWZpZXIgMHgwMTU0LCBhbmQgcmVnaXN0ZXIgMUUuQzgyMCB0aGVuIHJldHVybnMgYSBwbGF1c2li
bGUgdGVtcGVyYXR1cmUgKGFib3V0IDQ1IEMpLiBSZXByb2R1Y2luZyBpdCBuZWVkcyBubyBrZXJu
ZWwgY2hhbmdlcywgb25seSB0aGF0IHVzZXItc3BhY2UgcmVhZC4NCj4gDQo+IFRoZSBmaXggd2Fz
IGJ1aWxkLXRlc3RlZCBvbiB0b3Agb2YgbmV0LXF1ZXVlIHdpdGggYWxsbW9kY29uZmlnIGFuZCBh
bGx5ZXNjb25maWcgYXQgVz0xLCB3aXRoIG5vIG5ldyB3YXJuaW5ncy4gSXQgd2FzIGFsc28gcnVu
LXRpbWUgdGVzdGVkIG9uIHRoZSBYNTUwLVQyIGFib3ZlLCBhcHBsaWVkIHRvIHRoZSBpeGdiZSBk
cml2ZXIgb2YgdGhlIFByb3htb3ggNy4wLjE0IGtlcm5lbC4gV2l0aCB0aGUgZml4LCBhIGNsYXVz
ZSA0NSByZWFkIG9mIDEuMiBvbiBQSFkgMCByZXR1cm5zIDB4MDE1NCBhbmQgMUUuQzgyMCByZXR1
cm5zIHRoZSB0ZW1wZXJhdHVyZSBvbiBib3RoIHBvcnRzLCB3aGlsZSB0aGUgZXhjaGFuZ2VkIHJl
cXVlc3Qgbm93IHJldHVybnMgMC4gVGhlIGhvc3QgdGhlbiBjYXJyaWVkIGl0cyBub3JtYWwgdHJh
ZmZpYyA+IG9uIHRoZSBwYXRjaGVkIGRyaXZlciBmb3IgdHdvIGhvdXJzIGF0IDIuNSBHYnBzLCB3
aXRoIG5vIGxpbmsgZHJvcHMsIG5vIGRyaXZlciBtZXNzYWdlcyBhbmQgbm8gY2hhbmdlIGluIHRo
ZSByZWNlaXZlIGRyb3AgcmF0ZS4NCj4gDQo+IEZpeGVzOiAzMDhjOGZmZDVhN2QgKCJpeGdiZTog
U2VwYXJhdGUgQzIyIGFuZCBDNDUgdHJhbnNhY3Rpb25zIikNCj4gU2lnbmVkLW9mZi1ieTogWmFj
IFBhcmtlciA8emFjLnBhcmtlckBwYXJjb3N0YS5jb20+DQo+IC0tLQ0KPiAgZHJpdmVycy9uZXQv
ZXRoZXJuZXQvaW50ZWwvaXhnYmUvaXhnYmVfcGh5LmMgfCA0ICsrLS0NCj4gIDEgZmlsZSBjaGFu
Z2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQoNClRlc3RlZC1ieTogQWxleGFu
ZGVyIE5vd2xpbiA8YWxleGFuZGVyLm5vd2xpbkBpbnRlbC5jb20+DQo=
