Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C573C606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 10:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dvrZooiq;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lFWess81
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 695FA60AB8;
	Tue, 15 Dec 2026 10:33:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B-3AD2fEd5_y; Tue, 15 Dec 2026 10:33:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B42960787
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797330792;
	b=k0ncmTw1yr9ZYehUmBfHLiVreoXjvPLj1MN9uffwHrqP+BWR5goB0+Q7bcT/TkdoEUoQ
	 gL+Qth6QbSKwuccWo50s0SoVcxm/oVXxRs1kPYl/TSuRBjMTi9mHunraVuaoSLH3yVtZ1
	 4dwVl6c/Q6S+ljBe7MPOES3KKA7uJLKJjjZDQtYuBRbNGjbDlWaRwVxxkGqbuhIro3eQQ
	 5ZcTF41H6IdMeSN8Sr2M9yw9OVaatypX4zK7WxvXS0U79R+DMeBsZ2UKhzcuBFTuXb9qW
	 YgLJaLiWf3AQ3jTbIYk10YhmS2qVYT7zn2szYippYa5I8m2u11Ppg9yZqF6IL+JvDVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797330792;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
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
	bh=nG3OBGLOkQEf5kItMd6sNpXYv/ol9M3q07GkeTe+ioY=;
	b=PMiVuTuArQj8izUlAVT98TTR8dkKnukqvlgLpjZg2+8Q9QjOEZBi7ESjoLVZCMJdM9NK
	 vKQUQhjJ3kiYiE8MAr9BIYYgu/SDex338Gi6zGrniuO7oUB3t6DUVA1DYB185UTLRlkWv
	 jhqUyXkFPfqlLe8RvaZ6ti5b8uBDX0HsROIbaKFxQcW2gl8SR6/Lho9UoXqEEN1bxpQE/
	 QMYi9sx/DyWB1L0v5J1clzpLqV2GjS7Nrhu7dy6e0Q11nDhDalWR/GetDcu1+KUjje+YY
	 MOk6VbiMpqk6uSwWSbUvwnuoI9m/IvJRi4gI8MsAPxE2ZpsdgXhmq/stb28BnFv/c0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797330792;
	bh=nG3OBGLOkQEf5kItMd6sNpXYv/ol9M3q07GkeTe+ioY=;
	h=From:To:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dvrZooiq1sqdmyBdW6FNbJ/BH11bGMoEQ6B2iDuve8I1ml6dXdd1n5YiCu3szrpKm
	 cyRJoxUrMTDuEAvbdeRC5mOKM2hdgJc6HW+9NrDzmJ5tJH1tJK8RQkRLDy8dl0NQk4
	 3F75n4iVbRLG4WD1JunMpekEtEcz8nZhyhJwJ1kubxPk3Bk2/giRQzsf4uW4IBJVSq
	 +0N6eObCOmvpJahhGXlLioqN5vRM0fgRyaQ4A3VfZpHADoloWP2C/DpKvfM78BvfnF
	 KGULBL0ppwTEeERPK/jpOYnVN9xhoyhv99D3kD72qH8kclxf40OpFk4KDWHzCUymAV
	 xr5Ysf7xitpPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B42960787;
	Tue, 15 Dec 2026 10:33:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6FE7F1BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:33:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 55D3A4034F
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:33:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eflBsXODZU4j for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 10:33:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6843140338
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=lFWess81
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6843140338
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797330790; x=1828866790;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=nG3OBGLOkQEf5kItMd6sNpXYv/ol9M3q07GkeTe+ioY=;
 b=lFWess81gVNq6g2L/kiHvyr30TO2DxVAbMEXg0K4T1qOZq8NaRKOT85c
 UozdAYvcgLKxeP90+6afFPRwaZYGfo3SuPflv5BKjhAtT9HB/fhy+YY4m
 r52OwWL/UtGwWJhDv+ViwfGwlT0h2LJgyMAOnN1K5YJDtKH1yyVUsc06P
 APw6iry/UGrb6JSmevi9ZweK4riR0iJd0oWaXdYM5tFwtMuFaqh4l8ast
 hSVb8NA3ft8XxM5oPeymyiA9sN4hMyeWyryPiAT4m19YKqfeT6093fbwk
 jbgSPvIDvnuclns5u//catG6jqEgVz28CCqQBcfJJGURrx6VZORLBgW+R A==;
X-CSE-ConnectionGUID: R+Ei/V4STgOM1JwDICvcYw==
X-CSE-MsgGUID: aDe5Um9mSZ2QRFnAgHhxTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6233756"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6233756"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:33:09 -0800
X-CSE-ConnectionGUID: SM0ZhlmHSVCChXT1p+3Asw==
X-CSE-MsgGUID: XjwsDa89TFic/UFbwHNQOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16908281"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:33:08 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:33:08 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:33:08 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.54) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:33:07 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by IA0PR11MB8400.namprd11.prod.outlook.com
 (2603:10b6:208:482::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 10:33:05 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:33:04 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
Subject: RE: [PATCH iwl-next v1] ice: do not wait for reset when reading VF
 stats
Thread-Topic: [PATCH iwl-next v1] ice: do not wait for reset when reading VF
 stats
Thread-Index: AQHdi7Ua00lXQUOIRU+dED25b8cZ97dd59FQ
Date: Tue, 15 Dec 2026 10:33:04 +0000
Message-ID: <CH3PR11MB566895FA77C82E0D7C2E8FF9BCE55F2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261214102217.971469-1-michal.swiatkowski@linux.intel.com>
In-Reply-To: <20261214102217.971469-1-michal.swiatkowski@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|IA0PR11MB8400:EE_
x-ms-office365-filtering-correlation-id: 8e38dd4d-240b-483b-c244-08df5a96cd64
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|261021123027099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info: mA1ZGCZL2EZJjO+mGjsorDcxCDo9EfDlBFQXqTTmRFaVdjHOHgCPr56n9lbaLLqCOtN2zwJXVBs9VbeWcMusDgMHP+SVg0+SfnqGD2VlvXHsEGsUqAMGLIFi68wIrxsYSOj+SGUKfw/iA0eaTumHZ7tK8QSOeZvp6/+6SIlsGHCyw9gQCwtRIoXmoXUZwH0IUklSRmu7jhVHuwclCjxDu1k4SlyHO2nmUBsUbOT8V28d/g8IMhfXBQKTe9pCC4DvsmDW4L4o5RECeGojCIJuKyoTvVoOe06NJm0bfR8tF/usfCq0S20nBNVP8wk+XL3x3OFIN7DQLa6mcgPJzwciaQ1jkZO8cgRQwSU/C1G2G9qokOM7evKCelKEWyHdYMfzadE3rXMPojrKewd2nxXQzJlsFk5CTQ8A7zJr2pp/H02+K+FlD7Tnh21L+nbodPWNj8oDTkN4/PuhxW0D0a6T6Gb+zMdwbJca0041WTUa7XUaWX4rm9lB9Io47gLNpFaEOWkDnPStJ2SwLNebcqAWq6ZIxhF1DGe2nZjlDgbxN9ZCE9HlBL2VYg2ZYk6zIrt+zwJVNSIlXiTdgkVK4+B7X2oHkJsP6BdZ9V7yQ0pmlikGr+n39lKkSyRQ8d92VoaHg66iACLwPXPs6PLk7kGnuCkekHDy88dYPuz8GohB+PGzC781ekUngGa8SC8PfA0SMDp9Km0InGfQvKmF9A0s30tSXczGd52victW/7LX8TA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(261021123027099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?1bUD6ncMDtIqn75r5AtKYJ+HjFe3r3/V9upiZBXZV2zeaO2Yd1ebhL+gSN6y?=
 =?us-ascii?Q?j5aKq1KJA+7UGgYgZR7dpoqQygNvm/lL78t6qc1sNLLQH1fOSPX7RUPr5l3C?=
 =?us-ascii?Q?ilqj0LeK4OUSfUI4ECCbM1q/OBsc7/doE4WanJMEnm+h+GJ6OrKVOQqcmO+j?=
 =?us-ascii?Q?f0BO8mm485czz4hShfd7AiyvWFLNWn6Px44a+Zpgd8WDFdWudVAZrlHD2QuV?=
 =?us-ascii?Q?qqaIo7GPs5kGn+GYSyJrmcHg0PYlFeCNUYjMg4eVAujeO+o05fnwengwbx6M?=
 =?us-ascii?Q?vIrPSY7Qb34laQuuwCtcXEbbBLWeii9ztlPI8z2BGGdY/pJZ63tIKuvQc5d5?=
 =?us-ascii?Q?pGMFl1Z/k/5j+9Vy6DfoOePYJ4SyRXeEF71mbAWeeo9amOsc4J3zaCdIOwqX?=
 =?us-ascii?Q?R+kw4nuwd1jkGUP3RSTjOCnDIfjKDPTxK78JOs+5i559yuv9x/DIO/k6FyW+?=
 =?us-ascii?Q?FBXxgAjxv4sNIOIMm8sMHv/yGbJkm+vYms0UcJ5pcyq/S9VfYMZFzXIBjfZ8?=
 =?us-ascii?Q?5W3SO2Y9tJIJybX5Fp4msaQmIxFX9U9wzqsbgGTXCeK7RITcpBvZQYQbhh8v?=
 =?us-ascii?Q?FSIsmA8FM/EAGLCnWIWuif2B9KRrGUojVCyGXfb968do6L9RpFm8Zu44o+eV?=
 =?us-ascii?Q?5LM5leCEpEFaeaYBpt4Qo4AiuX+96poswbuDac6b0k+RUN/LSM6JiqRuNA+6?=
 =?us-ascii?Q?l86ZQEmDqvuZ1MI8h9wgBD1WH0xrYAEyLf5bkV5qYRNLInkvecaKIQVRiwY6?=
 =?us-ascii?Q?Jr9qNyajd/x2Edbp0eF1PCDHGkxTI/w85j4Pvqsiy721rm4trtQYuh9YP4LW?=
 =?us-ascii?Q?kH/cHrSbc3JhAd9PrwDaxSTG9DGLm6P5q5O+4uK70dNQ9p134jI57ZDYrwl7?=
 =?us-ascii?Q?Q4SuC4h4Pjbldbyf360Q5DaIG+a1HPZ7y4RRKPHWIjqqSpOIEhBaeAD5PLuF?=
 =?us-ascii?Q?9xS4edV1eA89zSStr+HXuftlo/Pl8vVtdOOJuSF7lPT1k+x117NKBiO5ddkR?=
 =?us-ascii?Q?4mdApYKyzq+6QRP5vuxt8TwnX0otybmQ4RwSRZq/8uhfT5DHDe/MsA+FE5Lr?=
 =?us-ascii?Q?gxY9LgvchJg8pFiskXdsx7VNfRXfJxYS1CUggYWHx3JDhs/g0AVzxuF3f0rv?=
 =?us-ascii?Q?QJCIaTM4oPNPKyKV6+fyi2uSJoMgReq9l1s+96BHkSoFtAxWJi2AyEGYYMrf?=
 =?us-ascii?Q?etTMM0WrGgq/nk0xKI+6rpCpvyre8nj+C+6zKmGLJozfZE5LNO8Tp1DyS8m+?=
 =?us-ascii?Q?bKwaxJpfYjQHzDrjSssSgI2dgVyKpZFfE6srzpbYkbvgP7juviJoPsIzTbWW?=
 =?us-ascii?Q?HM5OvCrv/5xBmc97SMq61kzvPCkTI6OwnxJvCKe11iF1Ksy7TNV4LXchCw2M?=
 =?us-ascii?Q?YB8+QOF2pgiEgYovFaw7WFYsbjqVV5zohzZRHf0I86yZiFnMZ+ppS+dVU8Q+?=
 =?us-ascii?Q?SiAa6Fom0gxe1VXqn356LaP1i7WEiSjZ95RsBKQ4EaVTegf/NkD3vpnOK3SN?=
 =?us-ascii?Q?5qddArakiw63CSmRXoyK5Jt5kVGCBSiDT/VAft9jwxL2au9b3POrd8dK2YhE?=
 =?us-ascii?Q?DDDFj2y3yvEBSN2eJ7BPp/nksuSsJNnWfpWxz3pM1SgwccI3yFotqI+hBhTl?=
 =?us-ascii?Q?HTMr2jYAh9YdPPDP2Sc9/5XxRMygaVroN7pHsrMBJk7vGcuZjmWULxthjXvO?=
 =?us-ascii?Q?QQqU4mvobXzi4oUZnl6jIOS58T/KqcgK8UmvEfZt9djMHCBOsy4uib7OLK9X?=
 =?us-ascii?Q?8YfZbJ+le84f1xK+t9FkOJIyLoU6IxU=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: bgLun0X/MIt0OSuPQMt4lg4u1/gdZHvQZnZzOIkULsT5jc+IdxzpXwGSTRISb6jUWE3LPqwq5RyBFelQUARNgFHFSW7cjun5V48j9EWTGpZ3V8tl/csH7K40a3QuBvInvckk6ej9A3JgVUBBvX6XTFqyAbGmQc6kzJuKvSj+9xxeHwZI6tk9gMmBOaNZuy24WbIQm0OSCgLU44MDkQQTflJd8KQvjHRkDfUWELMrfX1aiIRjdjc0nqayhKFSNH6liO2eteS5RVYcVCLyGlHooPe7SbQx8DcIy9oBJdtuyVTIfW/QgTzi3qb717xVJergMCzdaqZIDJCc8tK8IatVrw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e38dd4d-240b-483b-c244-08df5a96cd64
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 10:33:04.7211 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wybvmIVLPoah9P2uZv/JeqxaOTqCgMRL/9P65xqYMH3enK8OZ7ODLQJtNee35ba6fCJ3XdglfHq+JJnNyvjwSAZCfVBqSRbdHespKGGtnhU=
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



> -----Original Message-----
> From: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
> Sent: Monday, December 14, 2026 11:22 AM
> To: intel-wired-lan@lists.osuosl.org
> Cc: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
> Subject: [PATCH iwl-next v1] ice: do not wait for reset when reading VF
> stats
>=20
> For a VF, ops.ready() waits for the VF reset to finish. When VFs are
> created in switchdev mode, a port representor is created for each of
> them and registered with register_netdev().
>=20
> register_netdev() reads the netdev stats, but at this point the VF is
> not initialized yet. ops.ready() then always waits for the whole reset
> timeout (~850 ms), so creating many VFs takes a long time (64 VFs: ~56 s
> instead of ~1 s in legacy mode). A "VF ID: %u in reset. Try again."
> message also appears in dmesg for every VF.
>=20
> Reading stats does not need to wait for a reset to complete. The stats
> can be safely read whenever the VF is not disabled.
>=20
> Add a new ops.disabled() for this case. For an SF reuse the existing
> ice_repr_ready_sf(), as it does not wait for anything.
>=20
> Fixes: 54f077123952 ("ice: implement netdevice ops for SF representor")
> Signed-off-by: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
> ---
>  drivers/net/ethernet/intel/ice/ice_repr.c | 9 ++++++++-
> drivers/net/ethernet/intel/ice/ice_repr.h | 1 +
>  2 files changed, 9 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_repr.c
> b/drivers/net/ethernet/intel/ice/ice_repr.c
> index 4181b9409ab9..6744cba0e5ad 100644
> --- a/drivers/net/ethernet/intel/ice/ice_repr.c
> +++ b/drivers/net/ethernet/intel/ice/ice_repr.c
> @@ -64,7 +64,7 @@ ice_repr_get_stats64(struct net_device *netdev, struct
> rtnl_link_stats64 *stats)
>  	struct ice_eth_stats *eth_stats;
>  	struct ice_vsi *vsi;
>=20
> -	if (repr->ops.ready(repr))
> +	if (repr->ops.disabled(repr))
>  		return;
>  	vsi =3D repr->src_vsi;
>=20
> @@ -320,6 +320,11 @@ static int ice_repr_ready_vf(struct ice_repr *repr)
>  	return ice_check_vf_ready_for_cfg(repr->vf);
>  }
>=20
> +static int ice_repr_disabled_vf(struct ice_repr *repr) {
> +	return ice_is_vf_disabled(repr->vf);
> +}
> +
>  static int ice_repr_ready_sf(struct ice_repr *repr)  {
>  	return !repr->sf->active;
> @@ -470,6 +475,7 @@ struct ice_repr *ice_repr_create_vf(struct ice_vf
> *vf)
>  	repr->ops.add =3D ice_repr_add_vf;
>  	repr->ops.rem =3D ice_repr_rem_vf;
>  	repr->ops.ready =3D ice_repr_ready_vf;
> +	repr->ops.disabled =3D ice_repr_disabled_vf;
>=20
>  	ether_addr_copy(repr->parent_mac, vf->hw_lan_addr);
>=20
> @@ -519,6 +525,7 @@ struct ice_repr *ice_repr_create_sf(struct
> ice_dynamic_port *sf)
>  	repr->ops.add =3D ice_repr_add_sf;
>  	repr->ops.rem =3D ice_repr_rem_sf;
>  	repr->ops.ready =3D ice_repr_ready_sf;
> +	repr->ops.disabled =3D ice_repr_ready_sf;
>=20
>  	ether_addr_copy(repr->parent_mac, sf->hw_addr);
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_repr.h
> b/drivers/net/ethernet/intel/ice/ice_repr.h
> index 35bd93165e1e..712924888aaa 100644
> --- a/drivers/net/ethernet/intel/ice/ice_repr.h
> +++ b/drivers/net/ethernet/intel/ice/ice_repr.h
> @@ -37,6 +37,7 @@ struct ice_repr {
>  		int (*add)(struct ice_repr *repr);
>  		void (*rem)(struct ice_repr *repr);
>  		int (*ready)(struct ice_repr *repr);
> +		int (*disabled)(struct ice_repr *repr);
>  	} ops;
>  };
>=20
> --
> 2.49.0

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
