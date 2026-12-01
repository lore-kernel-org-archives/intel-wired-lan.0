Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F41606A33D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 07:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=25J5GJwf;
	dkim=pass (2048-bit key, unprotected) header.d=aweta.nl header.i=@aweta.nl header.a=rsa-sha256 header.s=selector1 header.b=ceZ8dQgr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 823A16079A;
	Tue,  1 Dec 2026 07:44:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XKAbPLsLpjAb; Tue,  1 Dec 2026 07:44:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E4D10607F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796111050;
	b=JKrTMlDxM1pef8S1wAJq3MUBGVFN043vhmYB16ZiSs9QwVOc4v/RsVnf/VEse1DBEink
	 Kek2+ITCRczA1kYywVDq7nYtWYeCK1t1oyrZRJrIxG+9kd4gmYhYNMPyTkXzbVUAzTjsJ
	 2792ZwMCtXMUcpen8l9R93K4pPvPzgZlU2RP1Wdp4qY8WURK5g+sJQaxIBTIi//s/2FT3
	 wdK0v2nxqNRDi6kfyacgEyzRPGv0xVFVO4aAjr690B6+RuFhV8UTUCY5BRaGNzXH02K1s
	 suPDC0LCUz2kk/H0jAp3x13Fuec399LPoYAlf3yLbilNdHcsSxjqI5Nwl8DAMbz/x2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796111050;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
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
	bh=CwvZxLLJaxkgx0JWmumgAlu00Et/PJ3Vo2ezS/LokG4=;
	b=Mvxaz9NuAbDhcKHEgfIwxrzFStypaUvJ/GLy3xeM/617RywPQyqu33dVSytuyjGPeX4A
	 WyJ+f3zqmaU9I0cMMhbyobOsrp2FTgwLx04oVVmcCQU2l9NRmrlmN2j8eCorflF5qqKW8
	 BF9T3DV3s4M+wP6qNhYifknwpy94b8OVCWd5d0+SNvguPJzi9y6u7eNXAnRJPHik7vxcC
	 FeX9Rgc3vbuqvrqG8KVjqMMOTgfCbmTGxsavtUpc3iwcd7VeYrVEvdFmygh010ieKC5zj
	 06DAYFqLffS5FfU+AZDnYtGoeBaUGLdnYc1A9QbNOhZ+DsW73cbRraCLJgHndm7arEQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=aweta.nl;
	dkim=pass header.d=aweta.nl header.i=@aweta.nl header.a=rsa-sha256 header.s=selector1 header.b=ceZ8dQgr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796111049;
	bh=CwvZxLLJaxkgx0JWmumgAlu00Et/PJ3Vo2ezS/LokG4=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=25J5GJwffCNSgb+G28yKZH48SI8kvsX6IWzg43GWgr56UTHRhyZ0BNBeSEVKdSC9o
	 uoGkUcSt1BZzs5KGyFCeeNXJtM9L6sQuiAz9gJLon7gcRi3Y+h9b97v0xTpUHxtQ2U
	 C+FFMW9PCZKubcQEFTAz5YRZadtUzMCCsE7CuSvc5iXARVWFqqvMMreH3DSJQj8sJ5
	 lFE3VKK9y1vaJsn5s0lPQokV3cVs+LMSFtTUtUMBA/m9NyQSxgtlHP7QZa4cadKQ5l
	 DAUDjY/RxwI8I3UU7/DfazfQe6fxhTcHicsNJx6oVzBEUSoZ0WaNiMezss++UjjCLZ
	 xcEQJSHvZ3eSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E4D10607F3;
	Tue,  1 Dec 2026 07:44:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 967E2373
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:44:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 889ED607F3
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:44:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r2sQOv_yNRPV for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 07:44:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C4336079A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=52.101.69.109
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.101.69.109;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=tkusters@aweta.nl; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=aweta.nl
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aweta.nl header.i=@aweta.nl header.a=rsa-sha256
 header.s=selector1 header.b=ceZ8dQgr
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11020109.outbound.protection.outlook.com [52.101.69.109])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5C4336079A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aweta.nl; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CwvZxLLJaxkgx0JWmumgAlu00Et/PJ3Vo2ezS/LokG4=;
 b=ceZ8dQgrRPkV+vzDtY9PPNTli028Hsy7r9RtimjWZOFPndp1/57fsxTange02OIFeGJhUCLJOlbgw8wIEM57owI8drdwe7pTgyrtuSs2JfTvfUFB0WWrjB+IuN2jT7GK0hAsjZm9RGuVmvm13ost/Nw+1eco+IrafSx+PvQSCqumEF/0QWnvvn2XTSDY9jIaomdB2JE6ssi+PGvNuVmyPo7LtDwW5MN5+wnoXOx80wMSC2ZRbl9uXS886eAU4acDYXQ/awR9hQfZXYcvYDC4oeNY/N0faLwQ2+W0zm3lkct4vZ5c3HEdGKc1INY5FMXE1IGdpAyFxI8UjolI0Nwj7w==
Received: from AS5PR05MB11020.eurprd05.prod.outlook.com
 (2603:10a6:20b:67d::13) by VI0PR05MB11522.eurprd05.prod.outlook.com
 (2603:10a6:800:245::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:44:01 +0000
Received: from AS5PR05MB11020.eurprd05.prod.outlook.com
 ([fe80::2dc4:6bec:d87e:3492]) by AS5PR05MB11020.eurprd05.prod.outlook.com
 ([fe80::2dc4:6bec:d87e:3492%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:44:01 +0000
From: Tjerk Kusters <tkusters@aweta.nl>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
 "przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
 <davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
 "kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, 
 "ast@kernel.org" <ast@kernel.org>, "daniel@iogearbox.net"
 <daniel@iogearbox.net>, "hawk@kernel.org" <hawk@kernel.org>,
 "john.fastabend@gmail.com" <john.fastabend@gmail.com>, "sdf@fomichev.me"
 <sdf@fomichev.me>, "sven.auhagen@voleatech.de" <sven.auhagen@voleatech.de>,
 "richardcochran@gmail.com" <richardcochran@gmail.com>, "kurt@linutronix.de"
 <kurt@linutronix.de>, "sriram.yagnaraman@ericsson.com"
 <sriram.yagnaraman@ericsson.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 "maciej.fijalkowski@intel.com" <maciej.fijalkowski@intel.com>, "p@1g4.org"
 <p@1g4.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net v7 3/3] igb: do not split AF_XDP zero-copy frames over
 several Rx buffers
Thread-Topic: [PATCH net v7 3/3] igb: do not split AF_XDP zero-copy frames
 over several Rx buffers
Thread-Index: AQHdeN/Z6t3g+MVd9UqfwNURgL7KV7c9HD2AgArBeFA=
Date: Tue, 1 Dec 2026 07:44:01 +0000
Message-ID: <AS5PR05MB110206F50BBC50AC8C87BC94BB94D2@AS5PR05MB11020.eurprd05.prod.outlook.com>
References: <20261120-igb-rx-ts-fix-v7-3-63b03045978e@aweta.nl>
 <179551973728.3135.7219099542453397459@kernel.org>
In-Reply-To: <179551973728.3135.7219099542453397459@kernel.org>
Accept-Language: en-US, nl-NL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aweta.nl;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS5PR05MB11020:EE_|VI0PR05MB11522:EE_
x-ms-office365-filtering-correlation-id: b3a33527-54b5-4531-4863-08df4f7eddbd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|7416014|376014|38070700021|56012099006|261028144727099003|10067099003|261021121427099003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|22082099003|18002099003|4143699003|5023799004;
x-microsoft-antispam-message-info: HwKZfOE+IyN8acbONd1A9zni9yp8510oRqSoZLt+sH9w0b8zbSQJ4qVtwHv13j8FVzewXmRjzRSUlbe5vsGPn5TLAD9df0ux1y0Hw9CsOkK+2XQbUNcFXQrYIE51EE8IwYJ5wVEAmcygz6fUBFp8UNYzkmu9UJaPApKn1sQGZZAEv0AEByjcjwJPy/aLvjuxL7HRDmsxPVGKmJguQpx+O16s+cP819XRhj/bZPfMD2nsaLVdlnsbl6HyYSf3E+zvIzsUhimBEQuV2uX1v/TgF6mz0yGY6CG9Cj4uj2uRCuxtZqFluVTiK2KS5IljaP4/xfCFpgZNHTqqYFSqI+IXEuv2nodLuNmqbOA7gXZU7lGLoMb7t3tBZQ8iH3x03074wYChV2OkQ0+G3zfKz2JwjBgWz0y4kY9kwu+4WSH5mpPMN6M2ztJeZqSJ83otDUEE81BxN26El4rRX6N1y1qmpv23c73S0pxs/8gsumgV7zLdh2kEK5JfMDTAEzK08rr6DeYAzWDvqLgnri/fzg9IedCenGH0xtt5lN4jw5Wcvtph4NK1PIz8k6pdqlRJnJyaQUDZArPghCmKKWkpGQjcmdwRZOtN0rrJQiEPPbcmpGpjdYaQtfQG4dRo4ToUR1kzsstPkos8pTiaKnlXpqzGQPLdehvF0PK3BSc3YrExmOF22ZKQAjX9qA0iTzK8f3s6fZjzQ7hx/ueyPtfV1BpI7Q==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AS5PR05MB11020.eurprd05.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(38070700021)(56012099006)(261028144727099003)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(22082099003)(18002099003)(4143699003)(5023799004);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Vkpaa2ZRY1dCaEt1eXV4S09oM3ZKdVFaWW5VME85YUxYa3UrMEN3UDNhS0Uw?=
 =?utf-8?B?VC9WV3JFdE1SaDBsNkhKZXpNRGpPY21OMG1WajhrbXl5NmdkVmxZalNGZVY3?=
 =?utf-8?B?dUJPSm5FbTJJcnArUFhkdUZTaWRxaTJlREY5MVFVVUhITS9JbjhhLzgrLzBs?=
 =?utf-8?B?THNQb2h6WHJ0WDBwOUR0dlpBM2lUejRYWkgwRWJkR2E2Yy92L0VUN3dJWjVU?=
 =?utf-8?B?U2hjdDhxb0pYK0RPNllFeWhMNERyaG5JRWZ5KzhwaHNhVDBJQmtrb2hkMWtY?=
 =?utf-8?B?UFpTOWJ3UkUzOE84QVJRWWlFa0JvM1lxRGJmM2NNN3pQRDlSa2F2eXNxQVhj?=
 =?utf-8?B?K1p6V2pTOFlwN0lwU040VHdFSDhYUFVrWmNvZmYxdTdUY1ByR2FZdzZTKzBO?=
 =?utf-8?B?OEQvOGZUbnQ3NVIxWXFHYU9FczZ2OTJxNjFnN2trSGlQU3R5cXBRWXBIa1U1?=
 =?utf-8?B?dWpmeDZBOUNHOXBDRjZoS29zSjBMYStOTmZkZnNQUGVoWlhwamljMHdLc1g3?=
 =?utf-8?B?a0VINjF1bloxcUlHcnpSTnI5Sm94OXAvZXpSVVZ4cngyQlRSWXpjbUc3NElo?=
 =?utf-8?B?WEZ6eUdDMTEzWDlVVmU5bnQwUWgwVEpkU3hBa2ZJelNzUmNEdml4bHdGN1hC?=
 =?utf-8?B?K3BRcFZVMi9pVkZJRnNIRDJ2azBmVFlmTGFoQnF0MHgzSXlpRVErREk3MDRa?=
 =?utf-8?B?R3JwVUZCN01SdDUzNWxnYUVJb2hVRkY3aDgrZHFieFJvNWRrUk9Pd3dWNHZ6?=
 =?utf-8?B?bW1OV2FYSkxnbnJ0dkdOeGdJQ1pTWUhFaWt6UXJjckhWR3ZQVGJEWWUvRFVY?=
 =?utf-8?B?MDVuNUpTT1Z0K3F0Nm44SDJtRFJqLzY4QmcrQUdBNGZ2Vmd3Kzlva1k1NHhp?=
 =?utf-8?B?VnVSUFN2RDhDUXNvZitMMmxTaHVDTVd1amJaQjROUmNoelN2UEgzS0wzbzhW?=
 =?utf-8?B?dDZORktjSEo0N0VodG5qTHo5TXJLMGJBcWFFeVFaUHNhV2FIWGljd0lrdGhL?=
 =?utf-8?B?VG1CZzdPQjNkM1NkUHFJRHE5Wi96UDByaWhyZU9SQXFIem84YVZuc2tYeTJx?=
 =?utf-8?B?NXlnanFGUEd0RFZoSy9DSWx6cU1zRUtiRkhSUzcyNU1PL1FYcGM1ZmVuRExp?=
 =?utf-8?B?N2lTb3R1ckppVzdDSC84UVNsNWFLekdUVmdzZ3RoeWVlTFlMdS9URTJDYUxu?=
 =?utf-8?B?a00wRk9Jd3MzMHE2eldBYWFzU0JkT2d0VmNMUUszNGl5Snh1QUZVTkpreWlk?=
 =?utf-8?B?dU1yZXIwNElmdW53elIydUwyb3BWclpCNFJzT01PaUVkQzVEWndGYUFiUVhy?=
 =?utf-8?B?YzU5R0dOQ1d1eGVWd3hsT3RnVjNrT1NnOVA1NEN1dGV6b0pPeGFTbGI0UE5h?=
 =?utf-8?B?aWtQRmYrbjRLdlNsVjJTYlhtMWhFTEJwTUdzZVY2WXpjcFBPSFNRTEZpZDIv?=
 =?utf-8?B?TnV5aWFva3kxdVo5NFp5Qnc3em44YnZlQVhoMWpuTlI2SHM3RnpnNC91ZGk2?=
 =?utf-8?B?djRmZkZjOEpFT0hvQnY2VHVpZUdPZ2xFYnJPWk5DL21EVGRHTEc1RDJISEpT?=
 =?utf-8?B?Qk9hQ2p1M21lWXBVb1VZWmovN051bUFONkRrZzEwSGFySHNOODM5VkdyU0kx?=
 =?utf-8?B?dUhRdWpUVUtaTmd2Um9lTUc5YitEZzQ2bXRZUTdRZCtpa3Ryb3p0Uis0amVi?=
 =?utf-8?B?bmNiMXR1OFMrbzd1Znl2bGx3Q1JjY2YrdUVQQW1lY3luVEZiVkxrcTdPbWtx?=
 =?utf-8?B?bXpOZGU5ak96WTZ0cUF5RkZIWVFqQ1FUOEpZMnR2ZWFZR3FnSlhaczBvRlpn?=
 =?utf-8?B?cmdVMDJoa3BjU0xRSEpuRVYvUTJ3cytDU1Mxbm4xdStPNWxWU21ROFFRK2xs?=
 =?utf-8?B?RHdPZG1uODZLWVIrT25Jblg4b3dMcmlBcG04UmtSdlFhUThJSTN1UnBhcWdO?=
 =?utf-8?B?SjZFKzI1WWNjdXNCQ1YzeE01VitnYlZLWGFqNGtLaVJVV2pZZnRpSFdCN1Vz?=
 =?utf-8?B?L1Vxd1A5K3hzWFdPQlpUZWdqSlVUcmhyM3lsUlN0azNVdE5lb0kxTzFTS1Br?=
 =?utf-8?B?ejRpRk5Nd1dMeENhUFdEL21rSXFCSTdlNXNCSnZ1ZmZNZm5MZ25sMHZJM0R6?=
 =?utf-8?B?MWdrZGJ1YUlkcmEvUE9oQm9LTGRDREpZN09BcUFlelpvci9vWVE5UFl1dEcw?=
 =?utf-8?B?dUlSZXF0L3h1S3BjbTZEZUhsWGxjYjZGWmJtbEhwa21uNlFrcGdjajJjYk11?=
 =?utf-8?B?eUlKUVF2SWtnRGgwOWdQaFk0dHlBQytGb3BHZnNvRHBLUmwzL0k1dUIxcUNI?=
 =?utf-8?Q?FESZfSJA7vdwFG8Kqk?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aweta.nl
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS5PR05MB11020.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b3a33527-54b5-4531-4863-08df4f7eddbd
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 07:44:01.4223 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 6546512a-ba20-41bf-9d8d-c076dcbf6fd9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SetvAcT4rskUhqnLdOuRaetNooUtxxkO4HBoTbMGfIPy2WSzEaRoFjylLgNNeeCIcX/zgWg+1Pnja0ZHllXTgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR05MB11522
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KFJlc2VudCBpbiByZXBseSB0byB0aGUgdjcgcmV2aWV3OyBJIGFuc3dlcmVkIHRoZSB2NiBtYWls
IGJ5IG1pc3Rha2UuKQ0KDQo+IC0gW01lZGl1bV0gVGhpcyBpcyBhIGhhcmR3YXJlLWRlcGVuZGVu
dCBETUEgYm91bmQuDQoNClRlc3RlZCBvbiBhbiBJMzUwICg3LjMuMSksIHdpdGggb25lIFZGIG9u
IHRoZSBzYW1lIGhvc3QgaW4gYW5vdGhlcg0KbmV0d29yayBuYW1lc3BhY2UgYXQgTVRVIDkwMDAs
IHNlbmRpbmcgdG8gdGhlIFBGOg0KDQotIFBGIGF0IE1UVSAxNTAwIHdpdGggYW4gWERQIHByb2dy
YW0gYXR0YWNoZWQsIHNvIHRoZSBQRiBwb29sIGxpbWl0IGlzDQogIDE1MjYgKGdsb2JhbCBSTFBN
TCA5NzI4IHdpdGggVkZzKSwgd2l0aCBSeCB0aW1lc3RhbXBpbmcgb2ZmIGFuZCBvbjoNCiAgZnJh
bWVzIG9mIHVwIHRvIDE1MjYgYnl0ZXMgd2l0aG91dCBGQ1MgcmVhY2ggdGhlIFBGLCBmcmFtZXMg
b2YgMTUyNw0KICBieXRlcyBhbmQgbW9yZSBkbyBub3QuIFRoZSBNQUMgY29tcGFyZXMgdGhlIGZy
YW1lIHdpdGhvdXQgRkNTIHdpdGgNCiAgVk1PTFIuUkxQTUwsIHNvIGl0IHdyaXRlcyBhdCBtb3N0
IHRoZSBtYXhpbXVtIGZyYW1lIHNpemUgcGx1cyB0aGUNCiAgMTYtYnl0ZSBoZWFkZXIsIHdoaWNo
IGlzIHdoYXQgaWdiX3hza19mcmFtZV9maXRzKCkgY2hlY2tzIGFnYWluc3QgdGhlDQogIFhTSyBm
cmFtZS4NCi0gVGhlIHNhbWUgd2l0aCB4ZHBzb2NrIGluIHplcm8tY29weSBtb2RlIHdpdGggMiBL
aUIgY2h1bmtzIG9uIFBGIHF1ZXVlDQogIDA6IDE1MDAtYnl0ZSBwaW5ncyBmcm9tIHRoZSBWRiBh
cnJpdmUgb24gcXVldWUgMDsgMTYwMCwgMzAwMCBhbmQgODAwMA0KICBieXRlIHBpbmdzIGFkZCBu
b3RoaW5nIHRoZXJlIGJ1dCB0aGUgYmFja2dyb3VuZCB0cmFmZmljLg0KLSBBIDMwMDAtYnl0ZSBi
cm9hZGNhc3Qgb3IgSVB2NiBtdWx0aWNhc3QgZnJvbSB0aGUgVkYgZG9lcyBub3QgcmVhY2ggdGhl
DQogIFBGIGVpdGhlcjsgNTAwLWJ5dGUgb25lcyBkby4NCi0gV2l0aCB0aGUgUEYgYXQgTVRVIDkw
MDAgKHBvb2wgbGltaXQgOTcyOCkgYW5kIG5vIFhEUCwgcGluZ3Mgb2YgMTYwMA0KICB0byA4MDAw
IGJ5dGVzIGZyb20gdGhlIFZGIGFyZSBhbnN3ZXJlZCwgYW5kIHRoZSBzYW1lIDMwMDAtYnl0ZSBm
cmFtZXMNCiAgc2VudCB0byBhIE1BQyBhZGRyZXNzIG9uIHRoZSB3aXJlIGRvIGxlYXZlIHRoZSBW
Ri4NCg0KU28gb24gdGhlIEkzNTAgdGhlIGludGVybmFsIHN3aXRjaCBhcHBsaWVzIHRoZSBQRiBw
b29sJ3MgVk1PTFIuUkxQTUwgdG8NClZGLXRvLVBGIGxvb3BiYWNrIGFuZCB0byByZXBsaWNhdGlv
biBhcyB3ZWxsLCBhdCB0aGUgZXhhY3QgbGltaXQuIFRoZQ0KVkYncyBvd24gU0VUX0xQRSBsaW1p
dCBpcyB3cml0dGVuIHRvIHRoZSBWRidzIHBvb2wgb25seS4NCg0KVGhlIDIgS2lCIGJ1aWxkX3Nr
YiByaW5ncyBhbHJlYWR5IGRlcGVuZCBvbiB0aGlzIGxpbWl0OiB3aXRoIFZGcyB0aGUNCmdsb2Jh
bCBSTFBNTCBpcyA5NzI4LCBhbmQgb25seSB0aGUgUEYgcG9vbCBsaW1pdCBrZWVwcyBhIGZyYW1l
IGluc2lkZQ0KdGhlIGhhbGYgcGFnZSwgYWxzbyBmb3IgZnJhbWVzIGZyb20gYSBWRi4gVGhpcyBw
YXRjaCBtYWtlcyBYU0sgcmluZ3MNCmRlcGVuZCBvbiBpdCBpbiB0aGUgc2FtZSB3YXkuIEkgaGF2
ZSBubyA4MjU3NiB0byB0ZXN0IHRoaXMgb24uDQo=
