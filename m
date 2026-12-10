Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E488606A32E
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 11:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0ik32GSS;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RaNhxYJD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4C75340B2D;
	Thu, 10 Dec 2026 11:23:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A3tuHgj2eJVD; Thu, 10 Dec 2026 11:23:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 76A9C40B2A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901835;
	b=VamfKaFWWAbzBERHzfQQxWwTt7DI6AgoG1dpn69z7ivfy17cDBaKLbGrqdZ+7xIxKMRk
	 11ns4TyHN3y3w5wcWtcqo1g559z0TV4VstVPehrJV5ZauPuNUYBmJJ1jACCpVFe5yB5S3
	 LscB6Q9eXKf1sU/s1A1SF2YQVfZoLo4l5dCOly4E+8UNPd8JSfuE8VkAn9CKnfBhylsar
	 EWhXG9sIK3IfDvDmaXXmjdIqh7hAfs+cAtUsmIFmT0aRITBBD9z3mTwouF6tnwqinWpRg
	 zIOhaM+nGQ/ouCXMn2+KFNtBB8NCe9/L8HGpsrqPq6n2eArRP3x2X16FkWxWRJRD3mA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901835;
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
	bh=cH/84+mq7aJ/e20RsSM0ix4InOkYbjjs5/QHDRackrs=;
	b=kIpym0fhWbxCxEcrTTGYoxMgPuHR+Rg3qqzKbj+WBOHqXi+8tsF/rcR4mNguRM/pIqmS
	 re8XTNQTASGln4ETm6o1J0qQIDnk7e9rn6vwidc0IqGZxDWHoKhmRWrGlPcXXK9kxO22X
	 xtVNU0AIVPNfAg+Q8gMa+lK5UUvKuJBo0ryPKQsEQkOizJDcNKeZRIhNFuez65BNyem0V
	 Npj4oYVF7K94u00tCrUNfLIUwcnVlVJAL8snSSIvY12ElYZjSrdWeA9kNsRpPeGZ6ExPM
	 Z2R71IF0up/0duhzKCTlksyCwGJ48dtiGMpC7cwwb6K5OjKn/Ed/GZurKi+m44QcsBw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796901835;
	bh=cH/84+mq7aJ/e20RsSM0ix4InOkYbjjs5/QHDRackrs=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0ik32GSS5QyygW0PazwNVNWgishf6QBtYsdSoxB/gQszAh84Txur6RhTkWag54Jtl
	 RYSNBMVtw+NBUYgqihs8ROFvGUQDzBAkhZpTmRhPrTLFuv2R8PvbU0UgeePXYv8lSI
	 jYq823wuB2iYIIA+6ZBi8HzhU/UXynDE6VlwuGFVxjVVnPYyUi4PrisdSX+MsW2WS6
	 ZDz+iDfv7BofPVeIszakT6BDIrvyHfoO3RdCvVjBAXhkdLVdUGV3I1TAmRlyl8R+g5
	 o2axFT4EysQXkHpXf3i5ApDUFrAG5a9uqrKzKdX2Iuklx8Uh3GJ0GkQWKfrlZ5dKyT
	 4ciobPNLc7pdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76A9C40B2A;
	Thu, 10 Dec 2026 11:23:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A49F3372
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:23:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 968C8405D0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:23:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2cXGY1PV-rgD for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 11:23:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A2D5340071
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.10
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.10;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=RaNhxYJD
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A2D5340071
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796901834; x=1828437834;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=cH/84+mq7aJ/e20RsSM0ix4InOkYbjjs5/QHDRackrs=;
 b=RaNhxYJDXA/LxfOG7IX8WNP3ZJMlB9V1urfz2kLwf1bOuLdNOUrHhf6K
 J9TKPMOLg5xeECgB4CYpYywPN8poKn9p/YSxqpA2mXxesyNjdMn5K44Wg
 b9DANmM+XBfy0Kz76GQRq3DbJNLg0YmYRzT25eNkPsO3GV3rhG46qIyRB
 /yxmSLn2DqrRTV2tYkYHKYbk+dM1P0YqEqBL7uWLICHuCSW972SmJZjcL
 N9SeWCARz81nEu1gs+xjnoHjSIF0Eq4+p9XWNwqNoqCS4p0X1vriYCv77
 rNtW6zfjvIU5gFT7+MDwqA5tzz8A3gfA04+hpkX2sxPp4uqpAqrdDkDux g==;
X-CSE-ConnectionGUID: W55UZnZQQqa1AH17D28Yhw==
X-CSE-MsgGUID: rUpTvENBTt+hnYgjXeouQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5839378"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5839378"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:23:50 -0800
X-CSE-ConnectionGUID: XrHDQVv0QUedW+qqwZvYzw==
X-CSE-MsgGUID: GqclN4w5T0CUbquvwi1ujA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17292872"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:23:50 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:23:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 03:23:49 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.50) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:23:49 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by SJ5PPFEF62BB3A3.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::85e) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 11:23:42 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 11:23:42 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Joseph Telaak <joseph@telaak.dev>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Maxime
 Chevallier" <maxime.chevallier@bootlin.com>
Subject: RE: [PATCH iwl-next v3 3/4] e1000: attach a CE4100 PHY through phylink
Thread-Topic: [PATCH iwl-next v3 3/4] e1000: attach a CE4100 PHY through
 phylink
Thread-Index: AQHdhqpsRF3XRKq+C0KtEEMMtjGcFbdWI+ow
Date: Thu, 10 Dec 2026 11:23:42 +0000
Message-ID: <CH3PR11MB5668955961397114D2AD64E567E5542@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
 <20261207-e1000-phylink-v3-3-c9976c2047b7@telaak.dev>
In-Reply-To: <20261207-e1000-phylink-v3-3-c9976c2047b7@telaak.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|SJ5PPFEF62BB3A3:EE_
x-ms-office365-filtering-correlation-id: 5ab1c3d9-1050-485d-df7f-08df56b00c0a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|921020|261028144727099003|38070700021|261102123227099003|5023799004|11063799006|56012099006|4143699003|10067099003|18002099003|22082099003;
x-microsoft-antispam-message-info: cB6Ho+NXbK88r83FvDraBVq+14uNTm1qIlPwZqmhyjzzO77V2cuNnYB6QCw9/zSJpFy8g0A66QS23GkPq2Mv2PJCfbgdQoxHH+uWoHXlVY9ZAWmcQpJPaW7jOIbGwa9GG7dviszPpHUDnX/asQW9Nqz26q8eHqwOPaQO1K7wypg7ysXzMT7jSBCRoxrq78cE6xQxVlu5wlQiaQ8Kj6GJxYBDNZV/rC/sOZe/bB0hN6bEaB7t0grAzUft8VKQiOP5Okx5g9yNsZz4ZtVslh3qWtHZd49Ot1nT9o2bLonFIzgO+omVqmll/4rFxvJoh/Nj3CxQBA9gWWF6Jo+GsA6SFouVlHS6wQZkM4Cw8LBEim1b5/YTIRBXCfI52biqUn79P1IV/G7dPTWmWhtPYvEt6NmLDOlybgX1pCgu5zEmHeaSlyHT64E+9SzXa4Ku1ayjE5mmvV3THKPaiR8bIjtc7aCcWWWH/H9Z25EF3macR+MOJ9Tb8ibrfE7csD12/iHa1NKgydv2f8N8T/L3+ag4OILC5AA8jS7mRL8YgPVqp1ogeOjqB8Q6cxNIzT0O5f15kq721O7CsTTVYLPsAvw0FQTuijDdH4mjSP87Nahie3Auq1p/r7Uo9YPmImx6pBOMzgm/esXeu6ghNNfpGRSCmCiyZgrViB5S2lKhdxvDQyYxgbGaOSv2tw/g3btJ2A3Kad9f3HH8NpoATTBsuAI13iJqF66nSmjTAY2JU/Moz7V9m7ur8GJowDlD8Gmpf3KX
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(921020)(261028144727099003)(38070700021)(261102123227099003)(5023799004)(11063799006)(56012099006)(4143699003)(10067099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZGhpT1F0MFZlK0FYMURlWHl3RXlJMGpLb1VxdW9uZk5Jc3poeERKZkpxK2Y0?=
 =?utf-8?B?Qm5XMUtGY1JGSzhjbmVCTjF3MC90c0ZkM0hJQXhpSjcrcHNzK2lxSC9ZUk5O?=
 =?utf-8?B?SlU2T3NnNzlGTUsydzEvTGhSV1EvMkdDWGxUVjRxSUtLVEJTcHY4dVUxeXd1?=
 =?utf-8?B?UTl0bjNrb1RSZzg1WDJ2RDlZbUxCT01vY0ppT0tta2hNL2xBTk1YRlFTQlNw?=
 =?utf-8?B?WlFVMXJiblNUSEZQek5ya21Ba253SVNBRWp0OTREOWxNOVZJTnZOdmxnektw?=
 =?utf-8?B?TVVLR3ppZE41bWgwU1EyN0trQzVibS85OHZLbGZyMkdPRjhqOVkwek1LbHhk?=
 =?utf-8?B?WE50Y3ltZmJtSTZ1R2NZbTNDQnhtTzFmb0cwWG1uT05iUzJCNnBBa1hFYm4v?=
 =?utf-8?B?cGNjeDcwTmYrVWNtamRXUklkbGo5aTFQYW91WlQyV28rcFo4OFdRRGhJblJp?=
 =?utf-8?B?dGlGVFFDS2hHVG10OVM0aGNDbXFSak4zRE4xZ0FTWHhCUUt4MDNzQm9XL21q?=
 =?utf-8?B?alVjOWMveGZsd0NZcUx3RDZxWVpkdE8yaFdsclhwQzRlNjJqTnRjMVVKSXhC?=
 =?utf-8?B?WnVFZGtTQlQ4dmRLaGc0S1JHb2VwT2NReXJycmhpVEJyb3l1U0NNK01zNFRD?=
 =?utf-8?B?TDBNZkZEQ292aGtHbVJYMzJaNHNQbGo5RFI0VWtDU1c2b0xid2dLYkxZZXV3?=
 =?utf-8?B?OVBUWkxvQm9kQTdobi8zUWk2SURQQnI0Vndxd1dJRjhHQk9Eb1FqQkRPb1py?=
 =?utf-8?B?Tkx0by9kdE5YZmpxcVEzbU1rS1JCanR4eGU2ZlBxT3FUNVZNdUdEeDdaQ1J2?=
 =?utf-8?B?N3l2andYUTQ5djBlanRzcmdWaTd0RzlzeXBxQ09VZWdpV2NEVmJBOGdpRUdu?=
 =?utf-8?B?bEdvNDRRWTZKN3IrcE13NUVCS3dwSitkRytCTGlWS2E0a1diZzJ6b2FFNHlV?=
 =?utf-8?B?L2xOd3hhQk12a1ZXdXZKeG4wUFJRMkRPWlA1VnlZOS81MzF5dDZycVEyTGFL?=
 =?utf-8?B?ZCswbWw0Y3A1bjRkSnhzZ25kWlh1NGZNLzBod3hPUVNEUSs3T2orMGVvWkhQ?=
 =?utf-8?B?VzRsbEZaTk0rb280T3Zia0F6a05vWGdKdXh6b0pXVXQzL1RaSjgvMFdtVW5K?=
 =?utf-8?B?bFAwM2ZwQVdxMDB0TlhJNm1Eb01EN01SN2FFTnltUnBtclR2UVRkY0dvZnRQ?=
 =?utf-8?B?RDBjUkNRdkkyT2czVzhoenlraDF6ZlFoa2JJdjQvUmVMRkJKZEhHeWZxcWUz?=
 =?utf-8?B?cFFzUU9RTTdBTmZ4aENmcGdhZWVUM3NqbVdiTXd1M214V3o4SjUyVXo3MGkx?=
 =?utf-8?B?N0Zkc25hRnAxUTBjdmxJWmJpNlpCdU81Y28xbzlDWjJoOFRCSGIyM3BjUVlv?=
 =?utf-8?B?Wnl6eU1WMllkd3pkaGhBOFo0eXdxNjJPMEEzVTJ1TUNid2dhbGF3bmJSMWZ2?=
 =?utf-8?B?Ym5uWHBjL05TQ3BQS2M1dUlkbzFrUVpIWGtmS2F2aDdCL0xmdTdieHl1enlJ?=
 =?utf-8?B?YVZrQnBIVWk5QWIvdGU4QkhqWnZ3Zk80U0dsajBkV2l4MThqN09FOHE1TUh1?=
 =?utf-8?B?WFcxSWJZZEp4elpnRXhISHI1VldzbDBickZaN2t6eEMzRVh4YnVTME9rUVgx?=
 =?utf-8?B?Z1VkL25zNHFvYUpxNTBHdjFtK2xJQ3JabWl5YzBTaXVXclVSSTltdmV1T3hI?=
 =?utf-8?B?MG84V1RaczNaNHFhalk3S0hqN3RSSEtTUlY0bStHcFJtOTFiR2VXcjdnVGhN?=
 =?utf-8?B?eWUyL3Qza0ZHY1EzNTgrYkVyRmk1VVFkWjdNcm1qaElVckRHQ09odXpVSVNN?=
 =?utf-8?B?OE8wUitRcWhyODVnOGQvbXk2cGZMbTdJQmtvWFZSVVJWVldrSnV0c2prYmJm?=
 =?utf-8?B?WldMc3JRQjZueXI5ZnA5TEhnRDVxVEEwN3J2bHpvTGI4QWt6VTlHNDZLU3RK?=
 =?utf-8?B?UzI3M1VnQVZ3eEJwcWNKTm5sSXI4L0NJWjBMYXB4b2xPZWxxSG5yWFkzQ3Vk?=
 =?utf-8?B?VmpGQ3lEMGdMenlkeTJ5VzVLVmQ0NU9EYzFFU3U0MFh0U0VZQUZPRUpmTkww?=
 =?utf-8?B?cjdydmlDVjh0cGUyRmRZYzNwcTcvb3pjTHFlR2JWWUNac2ppVVFDMVJUZWFW?=
 =?utf-8?B?YUhFSDZQQ0g2YjFDYkYwQUVCc0pVNW5SWHE4c2tmTU1DeU12eDVIWHdkWFpp?=
 =?utf-8?B?WVUyNlJKVnQ0UC9Id2ROVzU0ZUFJKzNubkxSZHNmZGU1V1FGTUJITUxTK0x0?=
 =?utf-8?B?TE9uUW5uNGhzVnhBMUR4NDk0N2h4V1B2bHpsZ2F6UjhJK1hIK0FqSnhuU3RH?=
 =?utf-8?B?d3EwSkxVVjBvK0tSbHdUREl2L0hQblVlckswbncwTVNtUHpjcEgwai9BSTh1?=
 =?utf-8?Q?ASxE/GTSNIUy0ox4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PVnhW7g0cYJ15Mq2ALa5yBFj3LseTwgiXl7DQuMgsWdyhIBZtQJaFyxKFMrywYsibHzPyV7iawTmf6pBitAR6i9Yri2lmQTECmQSZVEjSEnQrSZz65VGIjCmKR1iO+3jXzInFLfgIwPGXuYGm38i8iqK6nmluYTBHhtxYmM7uF4EL1nv+35ENnA8aXfkSKcoQGrLwLY3Do6DISMeaWnrKuNa8t5H5FuPj6y8icFnIocc3dUQyGhHR+A8y6ZnpCVQvk3iXM8eQoNwvJd1YBs0wPLdeGKiQrrX5zBed4vCplmf0Rw4//G6Eq5sUxh6s4L/620ZNrwlyhJKcu1M5E8obw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ab1c3d9-1050-485d-df7f-08df56b00c0a
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 11:23:42.5897 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BrRuuyGpBdnAm4sAEtBQHOLYYk4H34MxRy1+5BKxU2O9B4bl/cUxwXLLh5dvJkO6xQ8Opqth77LHS7/eJeAarOSodNuHKNmBbgC9LfcGYOg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFEF62BB3A3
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSm9zZXBoIFRlbGFhayA8
am9zZXBoQHRlbGFhay5kZXY+DQo+IFNlbnQ6IFR1ZXNkYXksIERlY2VtYmVyIDgsIDIwMjYgMToy
MyBBTQ0KPiBUbzogTmd1eWVuLCBBbnRob255IEwgPGFudGhvbnkubC5uZ3V5ZW5AaW50ZWwuY29t
PjsgS2l0c3plbCwgUHJ6ZW15c2xhdw0KPiA8cHJ6ZW15c2xhdy5raXRzemVsQGludGVsLmNvbT47
IEFuZHJldyBMdW5uIDxhbmRyZXcrbmV0ZGV2QGx1bm4uY2g+Ow0KPiBEYXZpZCBTLiBNaWxsZXIg
PGRhdmVtQGRhdmVtbG9mdC5uZXQ+OyBFcmljIER1bWF6ZXQNCj4gPGVkdW1hemV0QGtlcm5lbC5v
cmc+OyBKYWt1YiBLaWNpbnNraSA8a3ViYUBrZXJuZWwub3JnPjsgUGFvbG8gQWJlbmkNCj4gPHBh
YmVuaUByZWRoYXQuY29tPjsgUm9iIEhlcnJpbmcgPHJvYmhAa2VybmVsLm9yZz47IEtyenlzenRv
ZiBLb3psb3dza2kNCj4gPGtyemsrZHRAa2VybmVsLm9yZz47IENvbm9yIERvb2xleSA8Y29ub3Ir
ZHRAa2VybmVsLm9yZz47IFJ1c3NlbGwgS2luZw0KPiA8bGludXhAYXJtbGludXgub3JnLnVrPg0K
PiBDYzogaW50ZWwtd2lyZWQtbGFuQGxpc3RzLm9zdW9zbC5vcmc7IG5ldGRldkB2Z2VyLmtlcm5l
bC5vcmc7DQo+IGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnOyBsaW51eC1rZXJuZWxAdmdlci5r
ZXJuZWwub3JnOyBNYXhpbWUNCj4gQ2hldmFsbGllciA8bWF4aW1lLmNoZXZhbGxpZXJAYm9vdGxp
bi5jb20+OyBKb3NlcGggVGVsYWFrDQo+IDxqb3NlcGhAdGVsYWFrLmRldj4NCj4gU3ViamVjdDog
W1BBVENIIGl3bC1uZXh0IHYzIDMvNF0gZTEwMDA6IGF0dGFjaCBhIENFNDEwMCBQSFkgdGhyb3Vn
aA0KPiBwaHlsaW5rDQo+IA0KPiBJZiB0aGUgZGV2aWNlJ3MgT0Ygbm9kZSBoYXMgYSBwaHktaGFu
ZGxlLCBsZXQgcGh5bGluayBjb25uZWN0IHRoZSBQSFkNCj4gd2hlbiB0aGUgaW50ZXJmYWNlIGlz
IG9wZW5lZDsgdGhlIFBIWSBjYW4gYmUgb24gYW55IGJ1cy4gVGhlIE1BQyBhZGRzIG5vDQo+IFJH
TUlJIGRlbGF5czogcGh5LW1vZGUgZ29lcyB0byB0aGUgUEhZIGFzIGlzLCBhbmQgdGhlIFJUTDgy
MTFFIHRlc3QNCj4gYm9hcmQgcnVucyAxRyB3aXRoIHJnbWlpLWlkLg0KPiANCj4gSWYgdGhlIG5v
ZGUgaGFzIGFuICJtZGlvIiBjaGlsZCwgcmVnaXN0ZXIgdGhlIE1BQydzIE1ESU8gYnVzIHdpdGgg
dGhlDQo+IGRldmljZXMgaXQgZGVzY3JpYmVzLCB3aXRoIGEgZml4ZWQtbGluayBhcyB3ZWxsIGFz
IGEgcGh5LWhhbmRsZS4gcGh5bGluaw0KPiBpcyBzZXQgdXAgZmlyc3Q6IHRoZSBidXMgaXMgb25s
eSByZWdpc3RlcmVkIHdpdGggcGh5bGluaywgYW5kIGEgZGVmZXJyZWQNCj4gcHJvYmUgdGhlbiBk
b2Vzbid0IHJlZ2lzdGVyIHRoZSBidXMgYW5kIGJpbmQgaXRzIGRldmljZXMgb24gZXZlcnkgcmV0
cnkuDQo+IEFuIG1kaW8gY2hpbGQgd2l0aCBuZWl0aGVyIHByb3BlcnR5IGlzIHJlZnVzZWQ6IGUx
MDAwJ3Mgb3duIFBIWSBjb2RlLA0KPiB3aGljaCBzY2FucyB0aGUgYnVzIGZvciBhIFBIWSwgd291
bGQgZHJpdmUgdGhlIGJ1cyB0b28uIFdpdGggcGh5bGluaywNCj4gZTEwMDAncyBvd24gUEhZIGFj
Y2Vzc2VzIGFyZSByZWZ1c2VkLCBzbyB0aGUgYnVzIGxvY2sgYWxvbmUgc2VyaWFsaXplcw0KPiBN
RElPIGFjY2Vzc2VzIGFuZCB0aGV5IGNhbiBzbGVlcCB3aGlsZSB0aGV5IHdhaXQuIFRoZSBidXMg
aXMNCj4gdW5yZWdpc3RlcmVkIGJlZm9yZSB0aGUgTURJTyByZWdpc3RlcnMgYXJlIHVubWFwcGVk
Lg0KPiANCj4gV2l0aCBXYWtlLW9uLUxBTiBlbmFibGVkIHRocm91Z2ggZXRodG9vbCwgcGh5X3N1
c3BlbmQoKSBsZWF2ZXMgdGhlIFBIWQ0KPiB1cCB3aGVuIHBoeWxpbmsgc3RvcHMsIHNvIGl0IGtl
ZXBzIGl0cyBsaW5rIGZvciB0aGUgTUFDJ3Mgd2FrZSBmaWx0ZXJzLg0KPiBBcyB0aGUgTUFDIG1h
bmFnZXMgdGhlIFBIWSdzIHBvd2VyLCByZXN1bWUgaW5pdGlhbGl6ZXMgdGhlIFBIWSBhZ2Fpbg0K
PiBiZWZvcmUgcGh5bGluayByZXN1bWVzLCBzaW5jZSB0aGUgUEhZIG1heSBoYXZlIGxvc3QgcG93
ZXIgYW5kIHdpdGggaXQNCj4gaXRzIHNldHVwLg0KPiANCj4gV2l0aG91dCBhbiAibWRpbyIgY2hp
bGQgb3IgYSBwaHktaGFuZGxlLCBub3RoaW5nIGNoYW5nZXMuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5
OiBKb3NlcGggVGVsYWFrIDxqb3NlcGhAdGVsYWFrLmRldj4NCj4gLS0tDQo+ICBkcml2ZXJzL25l
dC9ldGhlcm5ldC9pbnRlbC9lMTAwMC9lMTAwMC5oICAgICAgfCAgIDEgKw0KPiAgZHJpdmVycy9u
ZXQvZXRoZXJuZXQvaW50ZWwvZTEwMDAvZTEwMDBfaHcuYyAgIHwgIDYyICsrKysrKysrKysrKysr
Kw0KPiAgZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvZTEwMDAvZTEwMDBfaHcuaCAgIHwgICAy
ICsNCj4gIGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2UxMDAwL2UxMDAwX21haW4uYyB8IDEw
OQ0KPiArKysrKysrKysrKysrKysrKysrKysrKystLQ0KPiAgNCBmaWxlcyBjaGFuZ2VkLCAxNjgg
aW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L25ldC9ldGhlcm5ldC9pbnRlbC9lMTAwMC9lMTAwMC5oDQo+IGIvZHJpdmVycy9uZXQvZXRoZXJu
ZXQvaW50ZWwvZTEwMDAvZTEwMDAuaA0KPiBpbmRleCBkMDE5NDRlZGExYTEuLjlkOTgwNTFhODBh
NiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvZTEwMDAvZTEwMDAu
aA0KPiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9lMTAwMC9lMTAwMC5oDQo+IEBA
IC0yNzMsNiArMjczLDcgQEAgc3RydWN0IGUxMDAwX2FkYXB0ZXIgew0KPiANCj4gIAkvKiBzdHJ1
Y3RzIGRlZmluZWQgaW4gZTEwMDBfaHcuaCAqLw0KPiAgCXN0cnVjdCBlMTAwMF9odyBodzsNCj4g
KwlzdHJ1Y3QgbWlpX2J1cyAqbWlpX2J1czsNCj4gIAlzdHJ1Y3QgcGh5bGluayAqcGh5bGluazsN
Cj4gIAlzdHJ1Y3QgcGh5bGlua19jb25maWcgcGh5bGlua19jb25maWc7DQo+ICAJLyogcGh5bGlu
aydzIGxpbmsgc3RhdGUgdnMuIE1BQyByZXNldHMgYW5kIFRYIGVuYWJsZSAqLyBkaWZmIC0tDQo+
IGdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2UxMDAwL2UxMDAwX2h3LmMNCj4gYi9k
cml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9lMTAwMC9lMTAwMF9ody5jDQo+IGluZGV4IGYzNjdi
ODc5MzhmMS4uNThhMjhhMjAzOTFkIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5l
dC9pbnRlbC9lMTAwMC9lMTAwMF9ody5jDQo+ICsrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2lu
dGVsL2UxMDAwL2UxMDAwX2h3LmMNCj4gQEAgLTYsNiArNiw3IEBADQo+ICAgKi8NCj4gDQo+ICAj
aW5jbHVkZSA8bGludXgvYml0ZmllbGQuaD4NCj4gKyNpbmNsdWRlIDxsaW51eC9pb3BvbGwuaD4N
Cj4gICNpbmNsdWRlICJlMTAwMC5oIg0KPiANCj4gIHN0YXRpYyBzMzIgZTEwMDBfY2hlY2tfZG93
bnNoaWZ0KHN0cnVjdCBlMTAwMF9odyAqaHcpOyBAQCAtMjgzNyw2DQo+ICsyODM4LDY3IEBAIHN0
YXRpYyB1MTYgZTEwMDBfc2hpZnRfaW5fbWRpX2JpdHMoc3RydWN0IGUxMDAwX2h3ICpodykNCj4g
IAlyZXR1cm4gZGF0YTsNCj4gIH0NCj4gDQo+ICsvKiBUaGUgQ0U0MTAwIE1ESU8gYnVzIGlzIG9u
bHkgcmVnaXN0ZXJlZCBhbG9uZyB3aXRoIHBoeWxpbmssIGFuZA0KPiArZTEwMDAncw0KPiArICog
b3duIFBIWSBhY2Nlc3NlcyBhcmUgcmVmdXNlZCB0aGVuOiB0aGUgYnVzIGxvY2sgc2VyaWFsaXpl
cyB0aGVzZS4NCj4gKyAqLw0KPiArc3RhdGljIGludCBlMTAwMF9jZTQxMDBfbWRpb19jbWQoc3Ry
dWN0IGUxMDAwX2h3ICpodywgdTMyIGNtZCkgew0KPiArCXUzMiB2YWw7DQo+ICsNCj4gKwl3cml0
ZWwoY21kIHwgSU5URUxfQ0VfR0JFX01ESUNfR08sIEUxMDAwX01ESU9fQ01EKTsNCj4gKw0KPiAr
CXJldHVybiByZWFkbF9wb2xsX3RpbWVvdXQoRTEwMDBfTURJT19DTUQsIHZhbCwNCj4gKwkJCQkg
ICEodmFsICYgSU5URUxfQ0VfR0JFX01ESUNfR08pLCA1MCwgMzIwMCk7DQo+IH0NCj4gKw0KPiAr
LyoqDQo+ICsgKiBlMTAwMF9jZTQxMDBfbWRpb19yZWFkIC0gcmVhZCBhIHJlZ2lzdGVyIG9mIGEg
UEhZIG9uIHRoZSBDRTQxMDAgTURJTw0KPiArYnVzDQo+ICsgKiBAaHc6IFN0cnVjdCBjb250YWlu
aW5nIHZhcmlhYmxlcyBhY2Nlc3NlZCBieSBzaGFyZWQgY29kZQ0KPiArICogQGFkZHI6IFBIWSBh
ZGRyZXNzDQo+ICsgKiBAcmVnOiByZWdpc3RlciBudW1iZXINCj4gKyAqDQo+ICsgKiBSZXR1cm46
IHRoZSByZWdpc3RlciB2YWx1ZSwgb3IgYSBuZWdhdGl2ZSBlcnJvciBjb2RlLg0KPiArICovDQo+
ICtpbnQgZTEwMDBfY2U0MTAwX21kaW9fcmVhZChzdHJ1Y3QgZTEwMDBfaHcgKmh3LCBpbnQgYWRk
ciwgaW50IHJlZykgew0KU2hpZnRpbmcgc2lnbmVkIGludGVnZXIgdmFsdWUgaXMgVUIgaW4gQy4N
ClBsZWFzZSBmaXguDQoNCg0KPiArCWludCByZXQ7DQo+ICsJdTMyIHN0czsNCj4gKw0KPiArCWlm
IChyZWcgPiBNQVhfUEhZX1JFR19BRERSRVNTKQ0KPiArCQlyZXR1cm4gLUVJTlZBTDsNCj4gKw0K
PiArCXJldCA9IGUxMDAwX2NlNDEwMF9tZGlvX2NtZChodywgKHJlZyA8PCBFMTAwMF9NRElDX1JF
R19TSElGVCkgfA0KPiArCQkJCSAgICAoYWRkciA8PCBFMTAwMF9NRElDX1BIWV9TSElGVCkgfA0K
PiArCQkJCSAgICBJTlRFTF9DRV9HQkVfTURJQ19PUF9SRUFEKTsNCj4gKwlpZiAocmV0KQ0KPiAr
CQlyZXR1cm4gcmV0Ow0KPiArDQo+ICsJc3RzID0gcmVhZGwoRTEwMDBfTURJT19TVFMpOw0KPiAr
CWlmIChzdHMgJiBJTlRFTF9DRV9HQkVfTURJQ19SRUFEX0VSUk9SKQ0KPiArCQlyZXR1cm4gLUVJ
TzsNCj4gKw0KPiArCXJldHVybiBzdHMgJiAweGZmZmY7DQo+ICt9DQo+ICsNCj4gKy8qKg0KPiAr
ICogZTEwMDBfY2U0MTAwX21kaW9fd3JpdGUgLSB3cml0ZSBhIHJlZ2lzdGVyIG9mIGEgUEhZIG9u
IHRoZSBDRTQxMDANCj4gK01ESU8gYnVzDQo+ICsgKiBAaHc6IFN0cnVjdCBjb250YWluaW5nIHZh
cmlhYmxlcyBhY2Nlc3NlZCBieSBzaGFyZWQgY29kZQ0KPiArICogQGFkZHI6IFBIWSBhZGRyZXNz
DQo+ICsgKiBAcmVnOiByZWdpc3RlciBudW1iZXINCj4gKyAqIEB2YWw6IHZhbHVlIHRvIHdyaXRl
DQo+ICsgKg0KPiArICogUmV0dXJuOiAwLCBvciBhIG5lZ2F0aXZlIGVycm9yIGNvZGUuDQo+ICsg
Ki8NCj4gK2ludCBlMTAwMF9jZTQxMDBfbWRpb193cml0ZShzdHJ1Y3QgZTEwMDBfaHcgKmh3LCBp
bnQgYWRkciwgaW50IHJlZywgdTE2DQo+ICt2YWwpIHsNClNoaWZ0aW5nIHNpZ25lZCBpbnRlZ2Vy
IHZhbHVlIGlzIFVCIGluIEMuDQoNCg0KPiArCWlmIChyZWcgPiBNQVhfUEhZX1JFR19BRERSRVNT
KQ0KPiArCQlyZXR1cm4gLUVJTlZBTDsNCj4gKw0KPiArCXJldHVybiBlMTAwMF9jZTQxMDBfbWRp
b19jbWQoaHcsIHZhbCB8IChyZWcgPDwNCj4gRTEwMDBfTURJQ19SRUdfU0hJRlQpIHwNCj4gKwkJ
CQkgICAgIChhZGRyIDw8IEUxMDAwX01ESUNfUEhZX1NISUZUKSB8DQo+ICsJCQkJICAgICBJTlRF
TF9DRV9HQkVfTURJQ19PUF9XUklURSk7DQo+ICt9DQoNCi4uLg0KDQo+ICAJfQ0KPiAgCXJ0bmxf
dW5sb2NrKCk7DQo+IA0KPiANCj4gLS0NCj4gR2l0LTE1NSkNCg0K
