Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB42606A331
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 12:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Rn/vgobS;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ksd5G8/b
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1256240D45;
	Fri, 18 Dec 2026 12:07:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M2fRglJyfXqY; Fri, 18 Dec 2026 12:07:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5188C40EE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797595643;
	b=CBkeWBxOt+JmHvrrbJVNKXF7A6V7Vdnn22epY9OxfdPaqLsPLvHjMn63fXUJTrwzsxgi
	 Bgo//3ctXiaE0o/W7dMSOgAroYSxT0jcI44565S0uuGvqodrfMGJLJ4nJX4vSOahZUxJg
	 67o15BIK42sP+5zgwYtylsXi9efp34G7yIkgg/zl/nOF6PkAxRQnF5jnSgKM8OqEtKL8O
	 Ub//TUVLVH0G4GXsjuSQ0QTyVRiNJtSR/bRLTCIcTvQ4+Dl8gyGIwF9fjIIZ1yQHbIJcU
	 8OoldRWbWYyeuI0SgNuD/mEO7BkCGFGRKAaNmdV8qgI8gW8OU0WrGWe1v8mLIpyOWmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797595643;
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
	bh=0wz9waBMk5gPjvd2tkuk/sXXjCuSvvT06n6+ognTpc4=;
	b=CFAAZIGapF0bzeFYKQVKtXExaTZCkxZV8A/I0nIBZbznMmOrvvz1DEmtLUlGF1y5j1vH
	 dJMadC7QWpZBIcz5m1VeNAUWO4zCB/jcLEozuN2UULfFEw7iPFrGe5ZRhVP2jFmY/CUE2
	 DYxeaRnxB1F+4XENR/hS9QLrDbb8Nd6crc1tRZqacWhi7b6J1tNX50ICeuhe+nkyzqL3C
	 nYziqkCCCqfIwO+SsQamquOiB11INU6Q3AlPPmgzn2+poDo58rxbTmpi//jdW7aqQ0azA
	 c1baQvPjn3ueYG+KGp3hSiFy/fZpAT+ngH/h3CuOsssgVLCkSq1hXrk8981pktPIWsA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ksd5G8/b";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797595643;
	bh=0wz9waBMk5gPjvd2tkuk/sXXjCuSvvT06n6+ognTpc4=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rn/vgobSDF69AlHCnrGqpPMbiAJwaaujQgTDYHZawc74Uo3VWTKr/nDYt7rBOP5dP
	 Kgu4TLk0JlA6KEY9ScGYRY4rHV7OSAFMPm3Wca4sKmOqZhFuRO5BOEn7Jwiji3pDY1
	 PO4XCEPmZVN+lyhOuvgyXiWdkqx1HecTTK9bBWyKE/kMe1zzEmgwxi8HLP6HWbY4te
	 6xfh43B1OrbdFlcApXnwh7j0E59mAl13bNn3yUyyyyhjoUZEmtTm7+5x+C9z0gNnQz
	 zpAmcagHCev1zvO5dKXW8l4kk3OBcoe1wb7xLVegOgGeKjhdbyHMlh5ee0Y4IQtHGd
	 uFXToFJRkKDNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5188C40EE6;
	Fri, 18 Dec 2026 12:07:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 59C96364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:07:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4B2DF40EE6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:07:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id osFVXPKOOfL5 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 12:07:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5543840D45
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=ksd5G8/b
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5543840D45
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797595640; x=1829131640;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=0wz9waBMk5gPjvd2tkuk/sXXjCuSvvT06n6+ognTpc4=;
 b=ksd5G8/bhuvf5ML6Bv5OIhFp10o0yjcYWtfhh6uKSJDfzAMI/lty/UI6
 IFQnqEnzIHNcmloOitTcXIfb70DixOUFRfowLjd88DYW/H9tQyfD2iKwi
 MpWNpB1qHNORViPb0m96ni4gTDupx4nZmwESZtfZF9J8yPBlt0/6rNK58
 Nybhs6z9C3660NajL5XNXShRQiTXgv4r6iezsz2rHscuanaYRmOAeW0Nu
 BUSbqeTg5sSLfGJNUmtQOEVV0wDJTQ4jngnV/bVDzm2Qcjjf9rLaXqvd+
 Eb47lgHVTcOyCeivYW5PPwRQmOKbqCfeP1oUNOybLpESAOdhMQZfVrkKz Q==;
X-CSE-ConnectionGUID: Ov+fQmyCTla9F9BAATQcUA==
X-CSE-MsgGUID: s0m/GruQSVuUc3CMGNostA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6613464"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6613464"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:07:19 -0800
X-CSE-ConnectionGUID: rogZHo1YQR2OsVQk6dc7+A==
X-CSE-MsgGUID: 4RLpMuYwTpG1rATG8O1Dwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9514841"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:07:19 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:07:17 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 04:07:17 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.27) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:07:17 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by CY5PR11MB6185.namprd11.prod.outlook.com
 (2603:10b6:930:27::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 12:07:13 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:07:13 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Graeme Smecher <gsmecher@t0.technology>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>
CC: "bpf@vger.kernel.org" <bpf@vger.kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, "Alexei
 Starovoitov" <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
 "Karlsson, Magnus" <magnus.karlsson@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, =?iso-8859-1?Q?Bj=F6rn_T=F6pel?=
 <bjorn@kernel.org>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>, Gerhard Engleder
 <gerhard@engleder-embedded.com>, "Lobakin, Aleksander"
 <aleksander.lobakin@intel.com>, "Ruinskiy, Dima" <dima.ruinskiy@intel.com>,
 "Keller, Jacob E" <jacob.e.keller@intel.com>, Jeroen de Borst
 <jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>, "Praveen
 Kaligineedi" <pkaligineedi@google.com>, Sriram Yagnaraman
 <sriram.yagnaraman@ericsson.com>, MD Danish Anwar <danishanwar@ti.com>, Roger
 Quadros <rogerq@kernel.org>, Meghana Malladi <m-malladi@ti.com>, David
 Carlier <devnexen@gmail.com>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>
Subject: RE: [PATCH net v2 7/9] tsnep: free the frame copy when XSK zero-copy
 XDP_TX fails
Thread-Topic: [PATCH net v2 7/9] tsnep: free the frame copy when XSK zero-copy
 XDP_TX fails
Thread-Index: AQHdjlarAFx0aegSKkiDTjid4PHwfbdis+Zw
Date: Fri, 18 Dec 2026 12:07:13 +0000
Message-ID: <CH3PR11MB566895481D585402A6558BE80DE55C2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261217184316.28888-11-gsmecher@t0.technology>
 <20261217184316.28888-18-gsmecher@t0.technology>
In-Reply-To: <20261217184316.28888-18-gsmecher@t0.technology>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|CY5PR11MB6185:EE_
x-ms-office365-filtering-correlation-id: e664a1c9-6b63-4e53-6cd0-08df5cff736d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|261026140227099003|261028144727099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|261022115727099003|261022105027099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: wJixIKPmPbhqPXah55h7Oxosh6dCIZ69n8x6dyobXOxxilcDgQ+PIq+KahskwekfQFxHKaFVFaSx1HqqbCCZpkVa3+iCkrTT6PwriFdTy6zS3pfV8tTmunvQjoYoichLKjlwZrV5r6WJLJC7YO/w8K3Uff43pfcxAhVXaSsnMHsYjujipt/9ByXk5GmZW+9uyIORr+rmju55/02/F5i/55G9A1Dt1qZPQ/1tJwvbv7Olgx03daoAmOX0SIe5amf9+SHmhWLugZm0qBZozasrYwj2cLzkE7CTVN7mbfd3gdbND0hFNFkrAEJ3Msa2BEHZ3TsUCIuVsGBUs31lsbFJc/23Ly29CN6NZClcP7+yn6qyqU9wgNViSk8rKLIMGiGiSSMdgQ4WgU/Y3Dd82Z6o1Sllk4dYLJpnZalodIRXQD3oYROd/IDep58tN/tM9O5ux3PW6jBGiW4lIZLCBVwE1w/Tow/SI5GQHOR0JzuFn6NW+TjSCXFmWYJo7H/NJgrxc0f6Q7x74wX9v2jnSqO5Z4sDHlh/X5w2Fb+Of+t7gCuNlhbZl/9ZkgwSlCaW0WcXasUK8dQyDZJOoBdE30g+Bl9VTpsph5ibDs/lbap7HcU+PlIJ2FZM7+cj29ln6xIH5rTdX8I5pSEtjQV+TG1frPxkh5PwpQ8xEMATghQkmk19D1IUSAtROv76Hgh25Iw2iuP1pkAvi3C2fYKh/V1Rs2/GFFtMJvT8zS3/Yk1SsPg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022115727099003)(261022105027099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?X8Dk0fqOEt9+IS5nNnOYVnhHEBRwhv8m0hBy4766q/hc/B8wbe0qzwovPG?=
 =?iso-8859-1?Q?Tgvn+84nTjyl8mDwcfD4ynEB7mnD3XrLBNysR+vS8uJ4Uav7USSL8dwNyZ?=
 =?iso-8859-1?Q?zH+jr/nTJLvvLHTYNzaGuxMmGRCew9aLwMnralfRh+H9LJwABXhguhJp4a?=
 =?iso-8859-1?Q?d5JXY10HOpTqCgK8/tnWWnMF3OQkHEfLKPP3NUpg7h4apig0t237XVescJ?=
 =?iso-8859-1?Q?RWOmZKs3oBVz9Ey499LWPbNdaWbzELizGQx7f6Xbaht3rqo9kwk8vaB4SH?=
 =?iso-8859-1?Q?xnkUSaElP5wgWxYOExTy+7S9kd9sHKqS9ZH+r2XWMQUKqC9bJ7KuSh/tEf?=
 =?iso-8859-1?Q?IbtLLSf5UOJXZJmM0x6S/UjVaNR2SJBUlvFU6Xplti6rObfLP0NV8RX+RW?=
 =?iso-8859-1?Q?uNurE4tAMvP5qlpcwxGV8r6Ef5YZnYZ4mQbBMDfcQdYfcB6GeWAjT/Oev7?=
 =?iso-8859-1?Q?EPorUYi9xqmGmDhVc8DHVfmX5V2pU8Wg6Xfr8Z3GAushPSX5ZsUuXOTm25?=
 =?iso-8859-1?Q?w2Q0wEOZiDfCuR6nuqLW4fwzlAU4ckC99KTjXhqkNcBLa22RuuHkWZe52+?=
 =?iso-8859-1?Q?O1zZzG2Edfm54k4ZfTdLkKkGmw42szdU3VEzKTJ7PcWFsepU+wJEveZG85?=
 =?iso-8859-1?Q?Dq5Uzey8O0RK1vBdregDgrUmoLAvD+k7rJX/T3uRxJ9RR57zosqRulVXol?=
 =?iso-8859-1?Q?rgYuTmi7nMWnik6OP5aEMDSIAt6kfR33NG1Xsi2pGOmLPk0qoTLOKFKQ51?=
 =?iso-8859-1?Q?opQjqHkEyPcOxwKc268H+9+7zTIrcOEg3zzbwZzRFKqJhAiwnHtAhqQXZ0?=
 =?iso-8859-1?Q?lppv55B5TQQNMr1aQArnvuwNSFDDhwEPZh0d8Edty0vu0amJlTkjIF3WIe?=
 =?iso-8859-1?Q?Q2bXjHKikeyVtzm/tD/JOwHtAUOluR9Q08VrTntXRPLe3n1ODTIXe7oUAR?=
 =?iso-8859-1?Q?2yleJ8PvxcONjsKr4/9L6D4bi7de46BjvaO5r+IOtDg6VnERyBuO+oArF1?=
 =?iso-8859-1?Q?h/ky5YckHGwSkpqAU6G7AsyGOeqGdJQ6YqONM1UoTy5KTW8JEkYA65GT8V?=
 =?iso-8859-1?Q?rMXkW7zxksw2AB5woPtZjXqsF41VTdU6t3QPlHLeR0VrheoTk2Xihw4bN+?=
 =?iso-8859-1?Q?RJZWnB8rO6stRiaLiyi35PgDfXmj2+qSe22hfT9g9mzh5ew3W5m5qcZ2KU?=
 =?iso-8859-1?Q?T+tJwMs2J3/8wEO/PY5Nx1xsw/DAy2TYwAWfR6iiB33UADM8IrprzpSc/l?=
 =?iso-8859-1?Q?npX9TifU4GCIpmtdSNfcMzVhaEIaEB4dpJdgxtvn8GW7wCzAB4yb7/WAQu?=
 =?iso-8859-1?Q?+qHefjpbbt/dG/j74ZaSRMEYjTLNNpIx1mIPM1vxU8wqJ5BELA/uuz1/sm?=
 =?iso-8859-1?Q?uDzMUeV+ksTfAzFG0BRKDTXbLIiffeINQ/eXXdCbg8cMJUPdSBig2AdO4x?=
 =?iso-8859-1?Q?b1nQEP7X2w4cw0DZmxR1uUu56bBXBE9Tmkm9UneSywglQVoPfL3C2uCnMb?=
 =?iso-8859-1?Q?v4kvfWWj2YMLkQlFm3o2ZEiBDvxSh8Ev5Wh6FxnNcNyihoWVUrE3W9Zp7d?=
 =?iso-8859-1?Q?pgY/+tRzV1Kmt8Jh7+WzJdlC1odzvPhUwPK/j54z5KbbwuNhfOj3M+la8p?=
 =?iso-8859-1?Q?kVhJwphHF1MJX3Mqd5CNK0Gg6CRN613oemMhdjvaVCFgrmWzOMenEvbRV9?=
 =?iso-8859-1?Q?7y7YFe8r972SKXGHPwKvaKhiwZnDR4Yp0acyrVNNYyTNS/VSquqHhfY+l5?=
 =?iso-8859-1?Q?i+NJfQEtKITeXeCn/2KOK3p6B3wmDof+X4UcdB+ZiTDDm0+iTi5jyOpZYF?=
 =?iso-8859-1?Q?NWeDzkNy4b4IBYzlPQkAm2odRQw5nJc=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: jU54va2BKoHacAr8vXjcu0t+x4SNLqA9pP1mB5i4ZWu91ctM6Mrtup7Y16ySytKzgwhHaqys1bssggHnY5AnncsOxfJ/8N5QUb+6igjcQBixcCdq6p5tMZEoAHp5wKcfaWtwMsF+5AKQcZ0GJ7jufb7k0k7pGkrYxCbAWuqgzKU1gCdJ56YIJ7EDuCgXSPjo5GbT2Yv89HwMqUD1JSHpJF//sdgQHddTA8oqdSBzPBRt+DUhBypfvR2k7AxYbIUSCReg8B0okNZtf60Rsl1UGFaras6FBTGoYL2GedIa1cbslc8zSfME2BChgoelq0qSUc+zJ0TwftDyoB7/0QRzvQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e664a1c9-6b63-4e53-6cd0-08df5cff736d
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 12:07:13.2356 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DlixpezLDBXtLPl17ig50DFhGwKgZ1MO4gZbt7ETHypomMr4k4CpuR9pF95Z96v00y10wPN8aPrAgjQCkKyam0T5aNETLnNEXOYT3OI/4aU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6185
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Graeme Smecher <gsmecher@t0.technology>
> Sent: Thursday, December 17, 2026 7:43 PM
> To: netdev@vger.kernel.org
> Cc: bpf@vger.kernel.org; Daniel Borkmann <daniel@iogearbox.net>; John
> Fastabend <john.fastabend@gmail.com>; Stanislav Fomichev
> <sdf@fomichev.me>; Martin KaFai Lau <martin.lau@linux.dev>; Alexei
> Starovoitov <ast@kernel.org>; Andrii Nakryiko <andrii@kernel.org>;
> Eduard Zingerman <eddyz87@gmail.com>; Kumar Kartikeya Dwivedi
> <memxor@gmail.com>; Song Liu <song@kernel.org>; Yonghong Song
> <yonghong.song@linux.dev>; Jiri Olsa <jolsa@kernel.org>; Emil Tsalapatis
> <emil@etsalapatis.com>; Ihor Solodrai <ihor.solodrai@linux.dev>; David
> S. Miller <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>;
> Jakub Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>;
> Willem de Bruijn <willemb@google.com>; Simon Horman <horms@kernel.org>;
> Jesper Dangaard Brouer <hawk@kernel.org>; Karlsson, Magnus
> <magnus.karlsson@intel.com>; Fijalkowski, Maciej
> <maciej.fijalkowski@intel.com>; Bj=F6rn T=F6pel <bjorn@kernel.org>; Nguye=
n,
> Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> intel-wired-lan@lists.osuosl.org; Joshua Washington
> <joshwash@google.com>; Harshitha Ramamurthy <hramamurthy@google.com>;
> Gerhard Engleder <gerhard@engleder-embedded.com>; Lobakin, Aleksander
> <aleksander.lobakin@intel.com>; Ruinskiy, Dima
> <dima.ruinskiy@intel.com>; Keller, Jacob E <jacob.e.keller@intel.com>;
> Jeroen de Borst <jeroendb@google.com>; Kurt Kanzenbach
> <kurt@linutronix.de>; Praveen Kaligineedi <pkaligineedi@google.com>;
> Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>; MD Danish Anwar
> <danishanwar@ti.com>; Roger Quadros <rogerq@kernel.org>; Meghana Malladi
> <m-malladi@ti.com>; David Carlier <devnexen@gmail.com>; linux-arm-
> kernel@lists.infradead.org
> Subject: [PATCH net v2 7/9] tsnep: free the frame copy when XSK zero-
> copy XDP_TX fails
>=20
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
> the copy is leaked. Free it.
>=20
> Compile-tested only.
>=20
> Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
>  drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/engleder/tsnep_main.c
> b/drivers/net/ethernet/engleder/tsnep_main.c
> index 5db04e209dc6..d25e6d7cd1ee 100644
> --- a/drivers/net/ethernet/engleder/tsnep_main.c
> +++ b/drivers/net/ethernet/engleder/tsnep_main.c
> @@ -755,6 +755,10 @@ static bool tsnep_xdp_xmit_back(struct
> tsnep_adapter *adapter,
>=20
>  	__netif_tx_unlock(tx_nq);
>=20
> +	/* With zero-copy, xdpf is a copy: free it */
> +	if (!xmit && zc)
> +		xdp_return_frame(xdpf);
> +
>  	return xmit;
>  }
>=20
> --
> 2.47.3

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

