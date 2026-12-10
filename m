Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3855606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 12:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pLeQt40s;
	dkim=pass (2048-bit key, unprotected) header.d=hydroquebec.com header.i=@hydroquebec.com header.a=rsa-sha256 header.s=selector2 header.b=ExN5JgT+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8B23B607BE;
	Thu, 10 Dec 2026 12:43:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ClPoVu21p-jz; Thu, 10 Dec 2026 12:42:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 004F560668
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796906579;
	b=k4cQFQsNwwxGo+3i9aLjMi5TiJU/ofiwMgw1W3jAeON0emJpUMQwqFliznJGYuOnbL6p
	 +AoQ1kEF0+JHsT3y8qcBqdCHTakz8LHVKEDVNihURqWC2c2vdI9Zlf02+YzPTf8EAJg9M
	 6nM7ZIngioSUHlMN4Z/Pf7HXlQW2k+F8DL0sqO4UYTGbYylnCdi2Uh0B4KgdhwOJ1Dk+o
	 6iH66n+Q7dgUYwbP3iN0iEhDnMwOvo3bZEngV2VVea3x7vm8LeOOpSQ6FerFetVzSD0xO
	 yRrNzcQKXcoSTMjDsIwvT4TjWX34tWr0OomGLpg73qGjDiMQqdov9kL/yx34UPDFoPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796906579;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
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
	bh=gYyYc7Krlj++AEtS+CoTTLbWF96JSmTgQ3lVydtorlg=;
	b=Q7B2m5ZejqdOPneudumsIQD5XssYrmHeXYEWJteuvmYzKYpjVHwnaa9lwkOeMRXy4tvH
	 gfRRn3t6FT/+JR3QIwNpGwGynVJOpoqQkLmQTVjkHgjKfxb21tvNkmFADM0TJyAx0aN2S
	 hx+qOc0W1aJVIFwkfzbS1rCAyqpHCAuYXP+oHBCEUT3jNwqtjsWEPs+HjRwgJcGXRTf6P
	 4PkYGzf/OU/WGftTgD5uWJq8/LJgO6b2tmaiQQjMndaF2AoROf5l/7h96ePkCWSFjqcyX
	 /c7Tl6tkk5uQyNHF74Ly/7U5XYAb/mSI5VspQQcid/el/a7huTHaiMfKVMchE89C6wA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=hydroquebec.com;
	dkim=pass header.d=hydroquebec.com header.i=@hydroquebec.com header.a=rsa-sha256 header.s=selector2 header.b=ExN5JgT+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796906579;
	bh=gYyYc7Krlj++AEtS+CoTTLbWF96JSmTgQ3lVydtorlg=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pLeQt40sj7v3YWkM2XXTQRqdUfM2KtNikA+jQbwhmBzBLhrC6jn+6yjNTOWOg7ip9
	 2ITJ8leSOtyH63MVre47xWX78pQediAsopyy4QasuBenvT1rWkYoA8oI2IcF4K8JLk
	 IuRLRb+RptGPE0LabPHTSoA8mDHG+7ZRbmemHg7AapLCOtcE+iB1t9ZuWru2XXVbS0
	 DC7lTfQ9VI0h0wpXFu5WfLCcWKQtXiqkFvYLvnRGxTqdCCDXnQDFa3k4k5OeY/UfyK
	 7oAi+GFXAqqiDOFl6GzUucRFoXqeD4oxocyR81SgHQRxiGIFYWWwYi/P40RuRBOqsY
	 B4eA/p5C5eKvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 004F560668;
	Thu, 10 Dec 2026 12:42:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AFE72478
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 12:42:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A18D4606A8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 12:42:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iTH0eATWW5Gi for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 12:42:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8DBAC60616
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=52.101.189.24
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.101.189.24;
 helo=yt3pr01cu008.outbound.protection.outlook.com;
 envelope-from=choiniere.vincent@hydroquebec.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=hydroquebec.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hydroquebec.com header.i=@hydroquebec.com
 header.a=rsa-sha256 header.s=selector2 header.b=ExN5JgT+
Received: from YT3PR01CU008.outbound.protection.outlook.com
 (mail-canadacentralazon11010024.outbound.protection.outlook.com
 [52.101.189.24])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8DBAC60616
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 12:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hydroquebec.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gYyYc7Krlj++AEtS+CoTTLbWF96JSmTgQ3lVydtorlg=;
 b=ExN5JgT++UEi0Sm7Ydj+SUaHlVvuyj7ze5Egp5cD3GF04gJulaGXfPJW2QwuFLb9ONMlPx/x1e5OT9Ka50M2xe1cWAe12vS3tA1BlHESYCFyeu6H5RPPDRtnmZcNdCenWN8DqM/zQvLK4CojFXEi6Gg6+WKsBZ96qfgxm2XvQi9QF35NmcqyE3Q5vPhYZgzqIU1CuGz6Bq8QtAVvtnHWdPL8yor83hOYf6BrWI3FGIfYTjsBDc9KSK18qk2hwvKW+/wZ7PdE032KihBr+89yyTfZT0ya77Ch9y50OyYZE3IIgs0SYFCtdzGQGr1KcRRSKxbjVwD/VNgr9GP7MaLO1g==
Received: from YT4PR01MB647290.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:18d::8) by YT5PR01MB918623.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:19b::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 12:42:51 +0000
Received: from YT4PR01MB647290.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::aae3:5d66:3923:ae40]) by YT4PR01MB647290.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::aae3:5d66:3923:ae40%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 12:42:51 +0000
From: =?iso-8859-1?Q?Choini=E8re=2C_Vincent?=
 <choiniere.vincent@hydroquebec.com>
To: Paolo Abeni <pabeni@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Simon Horman
 <horms@kernel.org>, Matt Fleming <mfleming@cloudflare.com>, Aleksandr
 Loktionov <aleksandr.loktionov@intel.com>, "stable@vger.kernel.org"
 <stable@vger.kernel.org>
Subject: Re: [PATCH net v5] ice: fix Tx hang dump using stale tx_buf[0].skb
Thread-Topic: [PATCH net v5] ice: fix Tx hang dump using stale tx_buf[0].skb
Thread-Index: AQHdg3DYQ7oK/RtgD0S1Gr+BfavCeLdV/CYAgABCx94=
Date: Thu, 10 Dec 2026 12:42:51 +0000
Message-ID: <YT4PR01MB647290A0A231806FD736A8296AE3542@YT4PR01MB647290.CANPRD01.PROD.OUTLOOK.COM>
References: <20261203-ice-tx-hang-dump-v5-v5-1-4a8c5e9257fa@hydroquebec.com>
 <147621eb-ac7b-4e70-9063-5858b6df3516@redhat.com>
In-Reply-To: <147621eb-ac7b-4e70-9063-5858b6df3516@redhat.com>
Accept-Language: fr-CA, en-US
Content-Language: fr-CA
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_74ec6976-0d4f-4459-9ebb-a5d0bc53b1ce_Enabled=True;
 MSIP_Label_74ec6976-0d4f-4459-9ebb-a5d0bc53b1ce_SiteId=f40a10f0-50ee-4880-9a37-6e1dd4ac2ff3;
 MSIP_Label_74ec6976-0d4f-4459-9ebb-a5d0bc53b1ce_SetDate=2026-12-10T12:42:12.891Z;
 MSIP_Label_74ec6976-0d4f-4459-9ebb-a5d0bc53b1ce_Name=Public;
 MSIP_Label_74ec6976-0d4f-4459-9ebb-a5d0bc53b1ce_ContentBits=1;
 MSIP_Label_74ec6976-0d4f-4459-9ebb-a5d0bc53b1ce_Method=Privileged; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hydroquebec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: YT4PR01MB647290:EE_|YT5PR01MB918623:EE_
x-ms-office365-filtering-correlation-id: 411ad3b2-252e-446f-695c-08df56bb1a67
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|261022075727099003|4143699003|11063799006|56012099006|5023799004|6133799003;
x-microsoft-antispam-message-info: RAMnrz426CklnMCCDTTZ1GXe8vMz99F6gMgoCpzDhKgAvO7eTIW4LOVUh4YvghtNWxveZePjuT/KqLcGSu3kW0iAUPmycDwK4tnpVDBULkQ2W/fwiqTLa7CFfyW4XEfUtPEUj8zTdbaKRSGXvcTIF1JrEXIG23gecpuZwM5gABTQkr17z29/BdYMZmPpo2rB5L/6vrXz3Yi0YGR5F4GVmVs/Tl4YmeGCqVXtOKZmiX2J2hgaShQGeSMUPTGlCmvh4xiEz9nya5T180JH2X0RF9kXfANnmwDvcKlLMcxnC3rkmIDwjeBH9UERSqRvV5CwVK55igAwllvzJdmcNawvlABiWwf/R9c8Z/Z1p2g8OjOeYNrGi8fRxwMQIqF1kwWyDamLorwugvWyRwMCQKrOvPNq3ng/NFDuf+ThN5MynufO5k+siTPd9UjQanDLF3q3+ZpOA2YgmoR/WTD+nV7hGRhXLDLni56TPFWGpPKpMxwKCKvnNH87OjXIhT1X6lv1hKZdzzvJL0dP3T/7M1ADDKoR4SdXQ8+ydXu+gN12+duR7qfl5WRzhd4HtSUnzVOyNGcLFnBj2z5ucKUKjLw3bFYOaqIA9ww91HSwnLf3T9w+fbX3VwXNOyEw4p8oTQZ8FIcDxoaIAbVwEgWOFg+nNi6hNuD0oI8YlAmBgSEX6KbL85VajzX1KhCnsQwkSQlsYY0jMib3FfDZJplWoTpgHj9pJ3LAK+DesQeIJSoDuvg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:YT4PR01MB647290.CANPRD01.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(261022075727099003)(4143699003)(11063799006)(56012099006)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?NKG7uPv3O27UQB72Cqa4MXZA1d1s+9JvC+DQ+ezghcK/oDnDyCVf6Yh3VM?=
 =?iso-8859-1?Q?KMXrgOrMDlDNnd1OmtBj6dc/1ijBftr/8ANZH3jYoL2dP/V76IviYcKBSI?=
 =?iso-8859-1?Q?cNgUtC6gQs57qVWvlHlZ2nooM4/0HjlZYdCu4h2TDMUDRdjSxxHK6hYc9/?=
 =?iso-8859-1?Q?UmnKJxgjYq3iR/+6lys78hoqrTn7iaEUeuHP6j82PdB1ib0V1o9HyBh0WC?=
 =?iso-8859-1?Q?Q/i2SG3/H16EjGudaFEbB0noDBuk9adxlpVrJ9BzcAb36aJu2GjhDhtjvd?=
 =?iso-8859-1?Q?bDHiiudrI+JXy3sZIC5No3+sS6nr0HS4Przrum7YoZDhAnUMDz/9qk3TNg?=
 =?iso-8859-1?Q?GRIlXZgq3hJWTipoq1X2x2fCngpUeHwI8Hrk0p93NzOBWKnwWzC9BSHuD+?=
 =?iso-8859-1?Q?fSHK9P08TnCk8cZqubgj6u5mBUBiWPhlhlZPYX4iCBPkMoBBD6A0nYnmYt?=
 =?iso-8859-1?Q?pn8SzTNyjGblgMgVy3SmCKNc1yLAZh3GVAh02/ITRgX/bTevAuA9Fu6swm?=
 =?iso-8859-1?Q?PMASiDwL6ZohFqjAGl3mMZr5nLSVD94zju3x6MRtYKevK/tcoPS+YtsrP9?=
 =?iso-8859-1?Q?fi2lSaFBPNItsCRvixo6udyg8kWmaStckTlSfNoR+04gRzWu1e9mgSYXGF?=
 =?iso-8859-1?Q?f4aZvFqTvfveyN62tYBJxt1wFgQAHRLww80D9oybBFIocorwmY4g9n+DFJ?=
 =?iso-8859-1?Q?GV8BlxrWDepwDptcW228CoW08q5h/pb/WLvu8m0kWOY48qZU89QbJI5+8A?=
 =?iso-8859-1?Q?xQu7cn4c+dzfxJtwNoqZpoZk0AwiTc4tyKu8z6D/Jw7CVTcq7yIvB6wSaB?=
 =?iso-8859-1?Q?Th1rrcjvppCQOdOlbTLpBI5Cp4g/ult9ZeEGcbP0mrOTeprQ3sMZ4SVkFx?=
 =?iso-8859-1?Q?DcS3GfvSwyr856WWu5Uxaj8nfaXWtVuAkI+GrOXO6GyJ24WEvIdbt+WBDp?=
 =?iso-8859-1?Q?cDC2oqi+pT6NgZvQIHSrw54qXU507BbX11i+4lylFLNT6fGi7fDgz9nnY7?=
 =?iso-8859-1?Q?P5QdaqVIOmg3n0P9+FwmXRwBVYCJoOfItE4EU5v5NqLWwww2Btvhr6n7Wm?=
 =?iso-8859-1?Q?BW1JzvYnRs+mpBQnMQ/N7FdL6oxblhcCjSHeQsHshaCjp7lkio5pEpOIcx?=
 =?iso-8859-1?Q?pS4sxHnp95LDChThPd1smfBTzwcRSDJ/MCDE9qrdymVdCqu+N2bYYhunXD?=
 =?iso-8859-1?Q?OYQXoJBB+s3RIW5vgOu1rPpXE3SvS8VBATRpYQRjRAfo/Nhp43fzWaSLIu?=
 =?iso-8859-1?Q?gfmH8zgG3YkEkx3yO3MpCEMwcfq3YE9cm/X4gbAQgEOy0gnjVRCTCzlZVk?=
 =?iso-8859-1?Q?MPewDqU19jRtvGWCe6VA93ShBdvVa684o4xNVMr6GlDLu1/bChDdbIBAGI?=
 =?iso-8859-1?Q?Gx5dwNVTu3QWYp3O4UvlyWMWbivI3pUs+J0ph8ynvRIlSc9FzcbVrYaFUC?=
 =?iso-8859-1?Q?TBt/0cAEgGP53HTSV4TeVYABqPLriSiPXB6DjKeAopr1KKr6V4/0g8QmE6?=
 =?iso-8859-1?Q?4jlOHyYgzcvVQ/ehJX+PFQG0E7d/r+0gl2XCvbRge4biebigmRHK6oeEx1?=
 =?iso-8859-1?Q?fq/U4ddRnca8MBHmrwZeFfbeE9+dI3QQIsJoOYq9BcIT5zF86dn1tEoGwk?=
 =?iso-8859-1?Q?nQF3k7nwxF+nmjK+nhwKOoQwC/z4cyO5/+5g5NlPkIEBxTl8uC2AN9GN11?=
 =?iso-8859-1?Q?+/ndQAFteqLDvxh3EnLLrWKl6wYkRWSl3wlkXx7trblPEEVcVjUecp9XKf?=
 =?iso-8859-1?Q?lQfP+rnxaM0JCBkA6xWslm0qccEPbqlmvIV/gNwH4Q+qaDnzTOocYSir6K?=
 =?iso-8859-1?Q?f6spDvbICgpRYDqitRaGg1pW+UK8APmwdfg8FcbVTe2jbwKTbr24?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: hydroquebec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: YT4PR01MB647290.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 411ad3b2-252e-446f-695c-08df56bb1a67
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 12:42:51.1167 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f40a10f0-50ee-4880-9a37-6e1dd4ac2ff3
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 20dx4Jr3jJVo6lhsxjlzUmtNoCXMQVq57nCRe3bu40hyMJ9DsjXq6WWIrsrBlgXh548CL78+01Y6wWCi6UkD8P3vUB34e5QKTEAqB0wHPYgjE0pjxAt2QOdfwuwiprfE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT5PR01MB918623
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026, Paolo Abeni wrote:=0A=
> Do I read correctly that you need OoT kernel changes to actually=0A=
> trigger the bug? If so this is net-next material without the stable=0A=
> tag.=0A=
=0A=
=0A=
You're right that the kernel used in the original incident included=0A=
a local scheduler patch, but I was able to reproduce the bug without it.=0A=
=0A=
I retested on Ubuntu 7.0.0-44-realtime, rebuilt with KASAN and lockdep=0A=
enabled, without any local patches or delay hooks.=0A=
=0A=
After an ice TX timeout, KASAN reported a slab-use-after-free in=0A=
devlink_fmsg_dump_skb(), called by the tx_hang reporter.=0A=
=0A=
Thanks,=0A=
Vincent=
