Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E7B606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 19:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=miDStNKe;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8cam/U6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9347E80F49;
	Tue, 22 Dec 2026 19:00:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gvXbE6y6Brar; Tue, 22 Dec 2026 19:00:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C322380F61
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797966038;
	b=RIDHz13H8k87DFw/1PF7qbg/TRJwwx21MLiZ/cFDjPJSOQi56WpIdlsr6oO8aomogl3C
	 HCDDr2P9VgoAV+aMssLbqeLER4eJAOcJQVNOsualwRfOjb2/gVJuRKq+X1GTl3NNU5n1K
	 3mwuCsqkUuEpVKIiMEIbPeKR/HBfA/Q6eN26FSdOaGTxBPzLmVB02Wma4gpLOgQonPARL
	 8PrNwJJc1hdU1JCrPtig4x1GjJDob/yTpYw9QlZnegz9rP3Xx8rbNOWbupVdPVMGlbZc/
	 zNLb4y0EkdrGXDglepUuuVQo/Y2W8ieCiibRTi2stsTUbvCI8vboozG8vvFBgPrFhEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797966038;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7q0xuwrAnJwrA0tXzLO8nmHwIRZXIRLXsOPf8SSrJec=;
	b=U004+lFUy8T9QPYI8quQtLBxNdo4nJ2gHeTUhoMfIwFE5uWIUlQkq0Bc/LKbwswbwyQp
	 nxozsobQRq2u9fbXlYqtGh7ch2l0q6t6JP/9Ziw4evaXaFAPzcpaLIRc8nB5jVS1VrFCh
	 m9SdNstiXYXVaOGX9utRdEoR0/BhEP/ZDh1+hFoLA4W6JlHwDmE1W6O9y47H8kln9Iixx
	 Z7vtYgaquluNIJgAJrdHmDe7tQmU06uETbbMGPdEVBmdNBIpW0twxzagUu9HTyidx0mpe
	 kSSJAVNcLNF+N32AwKbR5RrPF+K33HS5Bv1HF/rVhQsceIlq2oZ3VlWR2CN/dk503Tg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797966038;
	bh=7q0xuwrAnJwrA0tXzLO8nmHwIRZXIRLXsOPf8SSrJec=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=miDStNKe/vvMkd7nxBPEKxR0tXTL3GcatvhjAXLFup+/5Wrilkun5Z4rlk7mUgUBZ
	 LGDH4Xn16Nfdpc0TTfOKp4P6kMGy+4uUZkmxKj69bxcHB7mUMtjA/yJ/fDkBH9p4Ky
	 aAAnUgDQyIl8867HPLFQXSwyd/aqqW3PAU8lNK+BM8rGOTD2fgLTW8xPzZM9two2JP
	 sDzlXyEiE/JFjQntNl9RrcZfeRRvmMZ5b652Q4QxaGzl/Z0HpMKb2NJn2FTOF/I1zF
	 QOCFlcVrkWgbcwGToHfq3bUzka9/ONOZvqw+z/4amqOTnCT5OdsuIkZB5R54VE7LPG
	 yYkABWv8fq5FA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C322380F61;
	Tue, 22 Dec 2026 19:00:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 45D0F352
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:00:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 375C740655
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:00:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id avL9uj2PAJ63 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 19:00:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0199B405CF
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.4
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.4;
 helo=mgamail.intel.com; envelope-from=maciej.fijalkowski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=L8cam/U6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0199B405CF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797966036; x=1829502036;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=bbDw/PqbGJ4xAE7wQ9e5YYgVnxi5Vk6ePky0iWI42iI=;
 b=L8cam/U6MAP8I2/De9bOTDsdiqt/eWTwRhgWWXkqhbqbl0NiNflvacs2
 6tr3hDN4k35+ODMY1XzAMauMPDZXp25AnxRgGbva5bjOXS/sjZu8RoXVp
 LmriWr/TrkyfwClVfK+ucO3rONo3ehGu1yEjFSsOxRcVR31gy3MhE4V1f
 l2EBfON/DXX4wKu7MjgPRm8DxHtKfa7TYsOtlgQwxd9vM/vKqDE7SI49Z
 CLYYlneq0AfVkSNp8Jn8TenqSfwGrLWKijl4rxt4nosAnaMeVT46eVFS7
 Z6a5JpMy5QuHfM3kBFyXeHpMLJ7ZH5Tql1nMrvP0GXUQsGOIq1Hsx8QmT w==;
X-CSE-ConnectionGUID: s59acwErQkuG3KJCrEoDTA==
X-CSE-MsgGUID: bTsrjYVPTf+39a17SGq1fQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1839788"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="1839788"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 11:00:33 -0800
X-CSE-ConnectionGUID: 76Gnu6p2SBW9IHvZ4yvTPQ==
X-CSE-MsgGUID: fjj49NjpT7GPxEt8FIhCJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19278234"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 11:00:34 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 11:00:33 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 11:00:33 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.47) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 11:00:32 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by SJ0PR11MB8272.namprd11.prod.outlook.com
 (2603:10b6:a03:47d::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 19:00:11 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 19:00:10 +0000
Date: Tue, 22 Dec 2026 19:59:59 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Graeme Smecher <gsmecher@t0.technology>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <bpf@vger.kernel.org>, Tony Nguyen <anthony.l.nguyen@intel.com>, "Przemek
 Kitszel" <przemyslaw.kitszel@intel.com>, Jacob Keller
 <jacob.e.keller@intel.com>, Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Michal Kubiak <michal.kubiak@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Alexei
 Starovoitov" <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 "Jesper Dangaard Brouer" <hawk@kernel.org>, John Fastabend
 <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>
Subject: Re: [PATCH iwl-net v2] ice: set the Rx buffer length of AF_XDP rings
Message-ID: <ayrIr4DPByXTjzfl@boxer>
References: <20261218190250.53230-2-gsmecher@t0.technology>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218190250.53230-2-gsmecher@t0.technology>
X-ClientProxiedBy: DU2PR04CA0182.eurprd04.prod.outlook.com
 (2603:10a6:10:28d::7) To LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|SJ0PR11MB8272:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a6702b2-c006-4905-96bb-08df605dcd6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|10067099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021135927099003|261102123227099003|261021121427099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: m7/cMeiOP8lQe2p2RShpWsDYsp96uKKiSoQxaW0+pCdusT089fSx46/71CnltyP42aQ6AnuOXVLiX7GLoLrFt1AqVNeZKjPUIMGTf5OA2cXiKUxCXrodh5fNZfRyhPiC2TuTLsuwI9HIBfpS7U4lUiseOB5gGP6R7P+kcsvummwcsRZev1Na+LWBtXavMqoJUlKXgLrrRPJvwGh0DaEKxQQdh17maR8NfzV1o/nvM09PXX9c6r+YxosiFE0+65yov8lZoexEbbI4k5gkGlRCX+2vgsJlJwRuDAoWrcTSHibceN4t9+Q1kRU9Y1H0C4XhuS9FXAiDpPGzgGmF6WJab9KQ4F4480A+gvWyUpfkLPiUcPWV5IzZ13xhuD9Q2P0Ae2rFIhwAqSozbXsbgh9FvqyxHo/Gyez1b51hUXsKR8Fnis8xd8PqSabslaMrwCiZaa/pmFiZ1le9eZ7F7u5ohRdnrsDFTB1dnU2NapsVQ4WmSUJN2LvVwhgRbVTcPkb+6m/Ilwykipz8mREOXqyVVlddBbxDOvouLBWmjNCpijdBZvjImtjaV5Liod44teHDNrmhqdXHF6iao7hQenIRZiwdNGBTvIw+luaOiw6eD5RCMGqz6GtiL06gzIiC575j
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB868673.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021135927099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Dv4sCE4XfMpG36eOWD91zQMMMiHlMeygf99zWR1eO2Rl4oefp8shnRhXqD2Q?=
 =?us-ascii?Q?TlbtoUCJMm0EU2S1lXvK0vtqFr6ogg8uJVOFp03TJPVBc+Yudy7alGBfdqma?=
 =?us-ascii?Q?+wdDgjimaQHlHRhh3DioKk2p9ajv9OsFv2Cfqvi/SE+QZC6xB3K0i3f2wEkE?=
 =?us-ascii?Q?92yc+/aDOuNhMN9PXpFQE54mOTz2jz6g9dvJQfOA4Wfmf/byuFGXKsX779j/?=
 =?us-ascii?Q?Q4pbK73I11CXFzUBJbNp+ga5EYpvYT+bXRcoLpbHL8KSBiTMJnnQBSgU3j8W?=
 =?us-ascii?Q?Kr1U0kF4coCpP4Io/O3y50D9ZEaYrAXf8daO8H+yxIcT3UQgsk6lyzUmfBid?=
 =?us-ascii?Q?SOyNcHdIeGf6uL+OfRMVEa/OXtxUZ57ItE6quX09/6+j0M/hV2DXAeOOV4ih?=
 =?us-ascii?Q?jV9eMoRQome9Bq+IZNIGOwwQCaDZUHvHqizI1kFL9HaND5tsTbZnbxe7pHAZ?=
 =?us-ascii?Q?c/+gbtcvSZWxsLAXt/elLF+AROqInS0SoJ4BOIINKx6e/UtuWwm96RP3r0CQ?=
 =?us-ascii?Q?IyD/9m7YX90s/6IPk/3K7rvIlLH1Ryzp3KSCc2Lyf/DJEqDOaryQByBvGs4Y?=
 =?us-ascii?Q?K05w2zBfbawMMtzKbixkWY+eSgA/ChSJbbf/fwa90YW8K1KWQO6/pSvPFHKD?=
 =?us-ascii?Q?Cu3dXWYUIlC8zwWFdiXqqvnvqkwWAd3VTkrPOrupzXk+S59b/2w24aPhL5P0?=
 =?us-ascii?Q?SsDfYmk+rwsOwHVf+IoaowvbRN5pXpeKunwyoeTYPCMgDpgbTMFVE4Ab1xe8?=
 =?us-ascii?Q?/ykNM9M45NM2yj33H3gDiElozq5A0CbUoAM8KCV/xKZUQqNy5ojAmkLOnFGg?=
 =?us-ascii?Q?IK7vDZWLQmKqVCuTJQfzoGJXKGg6vsjBazhKTH+sdIwEB6N2Cp/D+aJjDoJ3?=
 =?us-ascii?Q?x8uZM9Aj7hMK9xlTNoDFWIuFiAqjCwp3mtZq1AYrgXJi7HU9wQYNN88IStO6?=
 =?us-ascii?Q?Sdo0f1ykf3FB2st/6hAWZZm9Ttd7yntG1MYd3T4g/eBhAjzL0TGB/UeKYSKa?=
 =?us-ascii?Q?M7OpQTCitWNLVIdGeY3LkNlzI4qQbV5PkFlIvEaz97299wwRlJklktuuPyBh?=
 =?us-ascii?Q?KcInbHHIvAtJYmw0nhlLELnNBH/PSQRGV0UNIgl55Fy3XOzGLedy5b7zwOnN?=
 =?us-ascii?Q?mOrb2ijxglv0zo9P+NTVG0pT8Ha7koBRL63CSRZ62PuZ72HZ5ZnzKggP7dcn?=
 =?us-ascii?Q?RHD6SiRasdXo4M1RoSdK8qgvMKNjodjomWYq+I83uUw0aLroR2u941cB1M3y?=
 =?us-ascii?Q?uPkcUcQrv50asdx00uFU1QmaCyvjuoDOoML9qXaWFgs4+cmEPNILTRvt4G52?=
 =?us-ascii?Q?SOZO8MR0AwbS3YJZFDqTtQqaghd+IZe+QOdzbgxvXVYZQsYaoPGX081yBfCv?=
 =?us-ascii?Q?WlNLoQbmMomCA7trccDE6hfQHnFin25nixxYGX2OZ5O/hzbBXjkO7f/M8Grg?=
 =?us-ascii?Q?Aq0La23GUclx5FOJyDEum+skYvk/MG+9Eut5J5p0A/UJyx03W/KJPRTfnFQL?=
 =?us-ascii?Q?Rox+MLBZ+uX9UMnpbDKOX6aGXmyTlvmOv1GuaTcWQDS9SqPr9AA/OLqR/w+8?=
 =?us-ascii?Q?E0DixCIscwLhvndUIpinnQIegjhLiHtsUdP5jU/pAlTV73AdgHnN0I8a3qBw?=
 =?us-ascii?Q?Gy8L/OWlmGLNb2uXQ2NQVkEXFLBnuxLQbgcimsbl68tcNLWvmPWP5oHeeUcX?=
 =?us-ascii?Q?O7QIlZdQIs6fHTZeW3lPr6UJZWQ8+WvXpaw3V6DHkK1MBfk+PWCnYdGiTzE3?=
 =?us-ascii?Q?rL1OoSxRSOqqN6+TPxN1K2Enq/hR0qw=3D?=
X-Exchange-RoutingPolicyChecked: Rvt45UtLmV3rv2VpMIlgRxAwaF+/uZJXDAgITFHDj4MoFlWhgKlA1DYayyKy5WQnWKbfpkLOqUi8p0d2tc10f7HiEomFjVkuGcKJCyllftbRUNcZ/cwfJihDz2aXRQkWIVJaJi3T3ALUaxHNz3m8fkyrgQKkB5dv4FNinZWRl7XxvnwOIyg90nSsDAO7JAXMXQ+A5DcRW4JD3YzAarZnVJM/+1UvPqOTuqIWseX/gMGvsriJhstn3ZPwl+qR6LrNX7hb4Jyur/vnWwzYm5mqdOt7U0DKpsx26Qm9oBzFYxTu7s4dWQGYDQfFMjokWeWvhDVHSUDLYic06yRmluUAxg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a6702b2-c006-4905-96bb-08df605dcd6f
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 19:00:10.5956 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 04bL065u9EOJTOYkROBrDUEgrg3tl6Msd6HkqaUuiAj168fCNvQ+SeZ2kxGXnvcVL5V45iNwkzzQkpis4exPXgOArp5y1rtYQTfDhJpxbPQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB8272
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 12:02:51PM -0700, Graeme Smecher wrote:
> Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
> and the NIC uses the value left by the page pool: 3712 bytes instead of
> 3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
> for the shared info, where xsk_buff_add_frag() can overwrite packet data.

I think this description is out of date now as we merged Bjorn's set where
we move the skb_shared_info storage onto xdp_rxq_info.

https://lore.kernel.org/netdev/20261210075229.2611142-5-bjorn@kernel.org/

Can you update the commit message accordingly and send v3?

pw-bot: cr

> 
> With smaller chunks or with UMEM headroom, the NIC can also write past the
> end of the chunk.
> 
> With 64K pages, chunks can be larger than what the NIC supports. Limit the
> length, as for the page pool.
> 
> Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
> bytes of UMEM headroom.
> 
> Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
> Cc: stable@vger.kernel.org
> Reported-by: Alexei Starovoitov <ast@kernel.org>
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
> AI assisted (Opus 5.5).
> 
> Independent of my other AF_XDP fixes, can be applied in any order.
> 
> v2:
> - Limit the length to what the NIC supports, for 64K pages.
> - Don't cite 4c75f44bd87d, which isn't in net.
> - Kept Aleksandr's Reviewed-by; the only code change is the limit.
> 
> v1: https://lore.kernel.org/r/20261217184937.29985-2-gsmecher@t0.technology
> 
>  drivers/net/ethernet/intel/ice/ice_base.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
> index 3c44e112acf96..9a359dcadf7be 100644
> --- a/drivers/net/ethernet/intel/ice/ice_base.c
> +++ b/drivers/net/ethernet/intel/ice/ice_base.c
> @@ -673,6 +673,10 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
>  		if (ring->xsk_pool) {
>  			u32 frag_size =
>  				xsk_pool_get_rx_frag_step(ring->xsk_pool);
> +
> +			ring->rx_buf_len =
> +				min(xsk_pool_get_rx_frame_size(ring->xsk_pool),
> +				    LIBIE_MAX_RX_BUF_LEN);
>  			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
>  						 ring->q_index,
>  						 ring->q_vector->napi.napi_id,
> 
> base-commit: 484e57d2728ce26614e362891e2567e84245eab3
> -- 
> 2.47.3
> 
> 
