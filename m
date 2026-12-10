Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17F4606A338
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 16:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gdP1EE9d;
	dkim=pass (2048-bit key, unprotected) header.d=bentley.com header.i=@bentley.com header.a=rsa-sha256 header.s=selector1 header.b=1UWzv8G9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8546381ED9;
	Thu, 10 Dec 2026 16:01:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hntpPV33x68k; Thu, 10 Dec 2026 16:01:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 98A4981F14
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796918495;
	b=eZFbrZJOQa5CAtPNK7MkHXIy02FC9u/tBzOK+7PNiGGQZ6Wx5CwBhyyT51v3KcBgEfiu
	 xhLVWdst5QWnqaECKxgR5tamwmE6ExGSdEnVsbvIw4M/FE2xwPzAvXVrm9EicCwYclu90
	 EHwsdw3s0acNPfidfazQo0G+E7nA/XsYBM0szyan84iyPyEDobcY3VgC3sIJRlUkrgqjr
	 aWL+DRoTGFUB79es4r7EjhRSOyBGeR/idrGwPG96yhca9J3bFvbvV805HWS43lJu6K5Cf
	 Saygf1qNuRTeAbB6ufPJnSagiVgpzD9PTtFIL/JlV+qD1ohXQxfXhWSSMAS14FvJ8fw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918495;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zVQfO/7o/CObJZHn3NUTNma03pWJmaEK6R8xMFLuV7s=;
	b=qfOZhF/hdHFFtdN/jBmrN1QiyMapnIr/8XQKsNm0NnhFoFWF5oqUbmiuEsdSSk3uUWj4
	 cTbQszCNFxfXUfMNakxCv8fyV2tjQeaI+RJGy+O7njKKqf9nQRpPtjSNHmlBUQCX1WfHK
	 ZQHuV+kuPXReRKxrNu/X2Afpg8vptmeyhPV9vqc6nFqVwyv+p7nz+cKgEEWBtA3dduIdO
	 J8ZPpkXZX6ixikDQLbPEv2xiGnONhnaegi43pRM4VW5G0xj9a10ctfk7hEqc7OjQezfdG
	 JKeEaMpg4YPMDMZY2hVPEZLXxR0443M+ulOala2PMUyl/VidsfZzGycDOaYyIDzjBig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796918495;
	bh=zVQfO/7o/CObJZHn3NUTNma03pWJmaEK6R8xMFLuV7s=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gdP1EE9dLf82e754KbMgp+UlG+WuPxBd6hrBWz6X1YfkpkEYm3g4g5rgqGwFDWsOq
	 fL3gNSCcdoGPnkv9/hWtmaNwaT8VFAMoC6Qnv2MGjZqgX8WUDZMppp43gvSt8sKK7J
	 aQrwGGJRFpsGlRZ6I4SyhRFuUuqoL1Z4Z2sc+/Mou3aDLZ6HrHJWR4xPDOooMmcID3
	 fw5+KXMJU/uoJY0DYJbbstZZyh0z/jGij3NO3KLvEt76M1m07O32r2YmceHgTvOhti
	 in2eXh7VG9edpwqN21HOR9b4C0g6hX3SeLscCULugE71yP2QTDIgFIANXPDPrJYZi2
	 qWyX1E5ZB3ltg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 98A4981F14;
	Thu, 10 Dec 2026 16:01:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 16D10478
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:19:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 14568605F3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rpf83MASNV84 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 14:19:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 07D3C60665
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=40.93.194.66
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=40.93.194.66;
 helo=sn4pr0501cu005.outbound.protection.outlook.com;
 envelope-from=michel.dastous@bentley.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=bentley.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bentley.com header.i=@bentley.com header.a=rsa-sha256
 header.s=selector1 header.b=1UWzv8G9
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011066.outbound.protection.outlook.com
 [40.93.194.66])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 07D3C60665
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bentley.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zVQfO/7o/CObJZHn3NUTNma03pWJmaEK6R8xMFLuV7s=;
 b=1UWzv8G9RWHvKF0JlY4Gj/fZ+8c6be5Ikm7BSklZrPU5/WghCs7/pBClhrhjVdO4K83ShmMw2q+uxTFQ5aYkhAalZyZD7iDGNvsh9FsesZnouOaAxHcc+uKrU3Kvg9uI8el0JHXZPWAHhpt8mcmy9+HehojNylrheWqofQk1aCHt3PSxGeX/Ae4zstlljRZd5claz2vQwcQ/e/KD34IulkOiKMRb3VGYzGEhE9ICj3Hr2k975UimBreIacRqGKNMhccYgLJL2wSRXGRa7zEz5FvlaM2Mk4h8tZvYIPiP/Q6IEpNmHcGWbsXjQ1DnIy1gDCPTO2AoNglCR6F4naUzIw==
Received: from DS0PR19MB626521.namprd19.prod.outlook.com (2603:10b6:8:3d9::22)
 by BL1PPF68C00CCC1.namprd19.prod.outlook.com
 (2603:10b6:20f:fc04::eb0) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 14:19:03 +0000
Received: from DS0PR19MB626521.namprd19.prod.outlook.com
 ([fe80::cb8c:8dd0:d463:caa4]) by DS0PR19MB626521.namprd19.prod.outlook.com
 ([fe80::cb8c:8dd0:d463:caa4%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 14:19:03 +0000
From: Michel Dastous <Michel.Dastous@bentley.com>
To: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>
Subject: [BUG] igc: I225-LMvP (8086:5502) lost from PCIe bus on every  link
 re-init unless 2.5G advertising is removed
Thread-Topic: [BUG] igc: I225-LMvP (8086:5502) lost from PCIe bus on every
 link re-init unless 2.5G advertising is removed
Thread-Index: AQHdiLBoxxRwkreYxEiAbkBhgt5cow==
Date: Thu, 10 Dec 2026 14:19:03 +0000
Message-ID: <DS0PR19MB626521297EFEA6FB9D227057389B542@DS0PR19MB626521.namprd19.prod.outlook.com>
Accept-Language: en-US, en-CA
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bentley.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PR19MB626521:EE_|BL1PPF68C00CCC1:EE_
x-ms-office365-filtering-correlation-id: e00d02f1-aaa4-4b92-1fdc-08df56c88abd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|38070700021|18002099003|260925021311599003|261022075727099003|260925022911599003|261026140227099003|261026121527099003|261022105027099003|261022115727099003|261102123227099003|261021123027099003|261021135927099003|261009223027099003|261021121427099003|260925021911599003|261028144727099003|10067099003|56012099006|11063799006|5023799004|6133799003;
x-microsoft-antispam-message-info: 5MOc+e2zlADyENPyW7AnUdT/KzFDn3QsawveOtCT2A0XrewTnoWQvrsiBG6yrNDP4X49ftkoiPKL7EuzJps4j3mRzZKTfsnRrTrqEmBPbYMz1dopgKFzSdS5Kwh3ba+EOVCcf97Lr9CdVK8BFtnteqbjx/1A1w+1QrNjeiaQVaMNDL5ainONkqWu0CINsDyldo0v1NMbludN14yZuBdiFdJkHwXYl5kepylmxHI9NFtqkdLqNeNRTX8FEEngiYsC/oAn9PVM0XDn6d355cbMlGwWbB9aC1YzpQ4d4NJKoK7IWpSb4U7mLPYKrbXgsKnkg2hMkPkiJj+AiQWK7qQzRbN4CNgQbK7zFYkvPEn/Izdikx6L4E278Y2mgDKNWTyg2s2mOIXFEd9hRcSTOvFzBDumm94yG9sx8P64Y1582heRM5aLTNDGEf5Kbg6NaKdNrJAUYT0WfGVpB9FNKRslDdo1wieafh4zSbjF6O2qqDYixlbqjZ8gBAFvntCGWWVvkNQwwnDogMjv2jsjxsp63nJUzOOM5jvkhDUaOwSMei/EkaCGQBv9BQuvkpe8TOUgI0eEFtBV0zHdUjT7z+jxcdZ1IXup0ByPRjzZtC15xOFurR6p/fTEizstkFMiqH0HITAiG8II43RVqb+0N2uwoUMGAq5GRYzqzgPr+YLAPAWYyft9tm9Nm9pc7ggY7kXD3B6TN1cQ9B/e3TlOSM1qg5SPp5VbrNrHAKry3RWLamI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR19MB626521.namprd19.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(38070700021)(18002099003)(260925021311599003)(261022075727099003)(260925022911599003)(261026140227099003)(261026121527099003)(261022105027099003)(261022115727099003)(261102123227099003)(261021123027099003)(261021135927099003)(261009223027099003)(261021121427099003)(260925021911599003)(261028144727099003)(10067099003)(56012099006)(11063799006)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?pJnQlMQsZxApUrS2YF72JqWW6Uo+dxq9aMJH9Eth4J0q8KF6OhTZTe259G?=
 =?iso-8859-1?Q?lCquRCf9dlnbLD6QOSpxvo0NgcmHiL1gT3KHohJ59WI2XQ32T4VDYeYquL?=
 =?iso-8859-1?Q?teXc+9tRp+KcI0abStlVdpNAGBwHLtNKRgvJvqTdXhQ1zrf1QNjnxbTKsP?=
 =?iso-8859-1?Q?DqbCYRxyZC1qFM4VXNh8HPI/oC7BYPPRXw3IzWBAffxYqMehJNPfT6MdAj?=
 =?iso-8859-1?Q?kL3divXONb0+73OWQTClfLSyW9p8mdGWaGHr2mBZGghHSzM+7MkemilrlZ?=
 =?iso-8859-1?Q?WOxsmzSOYWpj/LAsw5LHLfH58weHExq+aX8wO+2bScgOtw47XE7/wgG5p0?=
 =?iso-8859-1?Q?UYwCIm0VoIQU7AOTBUoAnY9bdQqBVOPddcwfZ0bG+GYIy0RPLLL6ZKvYzS?=
 =?iso-8859-1?Q?WU338MWYr5MGDzbSYzyqkczE0UDUQm2Y4defbUjyDu9C0FzSTkGC4RUccr?=
 =?iso-8859-1?Q?dofL5SX8mICiJUV4XR/iE3mt96Dusxm3rlsJJA6AtEt8U8ybMA63MumeKN?=
 =?iso-8859-1?Q?C9ifBc/G6ip6H/Tr4xnsVlaql69Zvxhqmc+UhtIQ445Zzh9BRIRUZIFZzO?=
 =?iso-8859-1?Q?RLqM60J1Uu7nb5BuuqLH3pibIptAFyBCyW/v4YVBoBqv9CG/YMdXwMNhkV?=
 =?iso-8859-1?Q?VZaR+t+9yuS64mNKUdEBFhPxxxjG90mN/QUwoIjfN/Ua6Yc01RmgMbsDUt?=
 =?iso-8859-1?Q?KXQ7FJ44r8gaFzqyCtEstJbmTkYdZW1smYSAYMY0flk2lGF68R04Zw4AvB?=
 =?iso-8859-1?Q?MeTFauZZJIABrZAVjiExNUCxTakRhyNlvU/mIGypFeH9wv1sl9bolc0AjG?=
 =?iso-8859-1?Q?B1eFv67HBlsRhitERK8NQqZptJ7U5T5/Is8nUHqmAYqti688U81M3pfKQ7?=
 =?iso-8859-1?Q?N3WUm7RjDoJEWjwxIfnYjywnJCLgpP+gZblK9DOAFjZ1CkpuC5zT7ehM1T?=
 =?iso-8859-1?Q?RPN9+/EPfyvCP270KPCxBe7Kv748zumwEyDchl2guwzf2pVAt6wkdp+MKH?=
 =?iso-8859-1?Q?r572ksZE7nX1yA2F5SeptmZawCYZRLFa7TG2PCpFLhRb4DRkIl42w4K8Iz?=
 =?iso-8859-1?Q?yO8XAAe1aGQAqosQLzEPeSAf+SRDrLE8TqYmB4XyNcqcMrYHLamKiEDEv5?=
 =?iso-8859-1?Q?t5/RFNBe5zls5J5mo+PAKnQrpeOxV9cT3oDYtm/G0UW+9p723dgM9AhjmK?=
 =?iso-8859-1?Q?k/0qX1rBJagGAgX3Rihmidpj0ttSAcADoWrU5b4iGU58NhFnj5yNzesFuU?=
 =?iso-8859-1?Q?OqYlrc/0tVori3uY+83b5JJgwQW8tbqiV+CTTw+YPA4RQnaZI4TLxaYeLq?=
 =?iso-8859-1?Q?zZqgNVKKhtCgh2yz+fiAuZQMRH8xgaLdzaI2YHzEm1ss2NPHndsajd1e9v?=
 =?iso-8859-1?Q?mcfeddBvBya/f3Kk1qHf2bdSz9hYZ7FGqcj6sX8qaZ4bk6mE+DpFAwYxSa?=
 =?iso-8859-1?Q?8KzV64P0AnbcS2k0ElU6OhxmEnJzIEnDlLmqt25jcjaa9uE642nwvh8qZ+?=
 =?iso-8859-1?Q?+KmczzgYGLTiQjqh8CYx5psLhh0SF8Rthog1nM9Jo0QFkG9nR08qcmvfsS?=
 =?iso-8859-1?Q?leZYIKrHYGy+OgK057bVwCu3aJyDgRvilYQzeRVhdV+PX1T35yumywS50S?=
 =?iso-8859-1?Q?HiL+JDScBvI0qsWmWNF36t3PrFMMEls1+xbaRBCmUK7ABZx/Sz0V51GlMR?=
 =?iso-8859-1?Q?YWY2Z6xJvwe9DwQYK9vSrhg35gKod3dsNVZnGGYP5rnKS6ALCcUnfzvGLy?=
 =?iso-8859-1?Q?51wTVTo1oEhfVHLZpmeznYoUh5+Xm25I8Eei8VewCx0amzy2oEuonzJW1l?=
 =?iso-8859-1?Q?MWuHg8FvmQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bentley.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PR19MB626521.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e00d02f1-aaa4-4b92-1fdc-08df56c88abd
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 14:19:03.0912 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 067e9632-ea4c-4ed9-9e6d-e294956e284b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DrFzS3UB3gXMydJxqVwBxYoddjGWLG3ryA/JI8fEsP5VzMwkcbzbAgtk8tExgaJEfvDEBw6pm+oZpARXLh4A2O8PYe1NLQHEYOGfIp+HoTE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PPF68C00CCC1
X-Mailman-Approved-At: Thu, 10 Dec 2026 16:01:34 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

The I225-LMvP inside a Lenovo ThinkVision P32p-30 Thunderbolt monitor
drops off the PCIe bus a few seconds after every link
re-initialization by igc (boot, resume from s2idle, ip link down/up,
driver re-probe). Limiting the advertised link modes to 1G and below
makes it survive. The chip has the "disable 2.5G" bit set in PHPM,
which igc does not look at.

Disclosure: this investigation was done with the help of an AI.
It ran the tests on my machine and wrote this report with me.
I have reviewed it, and all results below come from my hardware.

Hardware and software
---------------------
NIC: Intel I225-LMvP [8086:5502] rev 03, subsystem 17aa:2322, ethtool firmw=
are-version 1089:878d
Location: inside Lenovo ThinkVision P32p-30 (Thunderbolt 4 monitor,
          TB vendor 0x108 device 0x2252, NVM 39.82), PCIe tunneled
          over Thunderbolt:
          host Maple Ridge [8086:1136] -> monitor Goshen Ridge
          [8086:0b26] -> NIC
Host:     Lenovo ThinkPad P16 Gen 2 (21FB), BIOS N3TET64W 2.00
Kernel:   7.3.8-300.fc45.x86_64 (Fedora 45), in-tree igc
Switch:   link partner advertises 2.5GBASE-T

I have not tested a mainline or net-next kernel.

Symptom
-------
  igc 0000:6d:00.0 enp109s0: PCIe link lost, device now detached

After that the NIC reads as "Unknown header type 7f" and its parent
port shows PresDet- and DLActive-. A warm reboot does not bring it
back; only a Thunderbolt reconnect does. The same setup works under
Windows.

With default settings, 7 of 7 recorded re-initializations killed the
NIC (2 boots, 3 resumes, 1 PCI remove/rescan, 1 ifdown/ifup). The
first bring-up after a Thunderbolt hotplug always worked (7 of 7).

Minimal reproduction
--------------------
After a fresh hotplug, with the link up at 1000 Mb/s:

  ip link set enp109s0 down
  sleep 12
  ip link set enp109s0 up

Config space of the NIC reads ffff about 3 seconds after "up". No
suspend, PCI or Thunderbolt event is involved. lspci -vvv -xxxx of
the NIC was identical before the test, with the interface down, and
about 1.5 s before it died.

Analysis
--------
I added register dumps to igc (open, close, and every watchdog tick).
On the first open after a hotplug (lines abbreviated):

  08:08:08.917 open-enter  PHPM=3D00045a88 MGBT_CTRL=3D0002 MGBT_STAT=3D000=
0
  08:08:08.930 phy-up      PHPM=3D00045a88 MGBT_CTRL=3D0082 MGBT_STAT=3D000=
0
  08:08:10.592 wd no-link  PHPM=3D00045a98 MGBT_CTRL=3D0082 MGBT_STAT=3D002=
8
  08:08:10.851 wd no-link  PHPM=3D00045a9a MGBT_CTRL=3D0002 MGBT_STAT=3D000=
0
  08:08:13.034 NIC Link is Up 1000 Mbps Full Duplex, Flow Control: RX

MGBT_CTRL is PHY MMD 7.32 (bit 0x0080 =3D advertise 2.5G), MGBT_STAT is
MMD 7.33 (bit 0x0020 =3D link partner 2.5G capable).

- PHPM (0x0E14) is 0x00045a88. Bit 0x0800 is set. FreeBSD's
  igc_phy.h names it IGC_I225_PHPM_DIS_2500, "Disable 2.5G
  globally". Linux igc only reads IGC_PHY_RST_COMP from this
  register and never writes it.
- igc uses autoneg_advertised 0xaf and sets the 2.5G bit in 7.32.
- About 2 s later the 2.5G bit is cleared again. igc logged no
  autoneg setup in between (dyndbg was on), so something in the
  device cleared it. The link then came up at 1000 Mb/s.
- On later re-inits the device dies at about the time the link would
  come up.

Workaround
----------
  ethtool -s enp109s0 advertise 0x02f

or, to apply it before anything opens the interface, a systemd .link
file with:

  Advertise=3D10baset-half 10baset-full 100baset-half 100baset-full
            1000baset-full

With 2.5G removed from the advertisement, 12 of 12 re-initializations
survived: 4 ifdown/ifup cycles on the instrumented driver, and on the
stock driver 1 driver reload, 1 ifdown/ifup, 3 boots and 3 resumes.

Ruled out
---------
- PTM: a build with pci_enable_ptm() and cross-timestamping removed
  still failed on resume.
- ASPM, runtime PM, D3cold: all failures above happened with
  pcie_aspm.policy=3Dperformance, pcie_port_pm=3Doff, power/control=3Don
  and d3cold_allowed=3D0 on the NIC and the Thunderbolt bridges.

Not verified
------------
- I did not capture register dumps of a failing bring-up, so I have
  not directly seen the PHY negotiate 2.5G before the device
  disappears. That step is inferred from the timing and from the
  workaround.
- I do not know why Windows works.

Question
--------
Should igc honor the PHPM "disable 2.5G" bit (or otherwise not
advertise 2500baseT/Full on this device) when it builds the default
advertisement?

I can provide the full filtered kernel log, the diagnostic patch
(against v7.3.8) and the test scripts, and I am happy to test patches
on this hardware.

Thanks,
Michel D'Astous

________________________________



This email, including any attachments, may contain confidential and/or prop=
rietary information intended only for the use of the recipient. If you are =
not the intended recipient, any distribution, copying, or use of this email=
 or its attachments is prohibited. If you received this email in error, ple=
ase reply to the sender immediately and delete this message and any copies.

Bentley Systems has taken all reasonable steps to ensure that this communic=
ation is free from viruses, data corruption, and unauthorized alteration. B=
entley Systems does not accept liability for any damages that may be incurr=
ed as a result of this or any communication by email


[https://cdn2.webdamdb.com/220th_sm_EdpYPzNrja101cmW.jpg?1691764309]
