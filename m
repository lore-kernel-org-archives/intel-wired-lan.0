Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6214606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 22:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ueWROcM1;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c3PSeyvC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6CB4D805AE;
	Tue, 22 Dec 2026 22:41:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hzctlUMZIBuK; Tue, 22 Dec 2026 22:41:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8DC5380C04
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797979293;
	b=NZ/BlKieY7eTR2dz+VzrZP6ScZMDQ0YXlR5ti+dlXwncNQ0KCIT35vkEQ/vcq6ss8W3P
	 TXMV52bdjwojJQSAUBK8Y1s5bP1lTKB3BcGRD237ZFmMtn/94xh3YLgutl6k2qsQ/gQmj
	 oqpW5D4PvXjuc1YTAhk8Ho5mrQiYJRIBtBGH7j7Vm+ncIcdGGSH1eKlfPzH4azd+u3dW2
	 N/8AR6u2xXMeHjUNP7hFehaKv1rQ/QxfkSnGj1f4+DFmSovhndXumtnq4kd6iDHyZBeQ0
	 y4YzYPD5q1+5BHXQUIxR2Qih4bEkkeRQVFxbMg/dEp5XWCQ5g8OG1mT+DAOxCZCWKmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797979293;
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
	bh=XijRSwp+NdxhFIq2jUVgSkb3zyAY1udB5SD14QgvhnM=;
	b=H8iJuG3OfBDJzut1w1XDXIoyzZqokdj+xmO8H0wjmgcC3TYRAjhs8Yrpuv3w2mnQB8WZ
	 WpLI2NncAQk8MEiZufMVoMqQr339mCnhBIfIdtGwwIttTIvpTGJk+6X5PEGMlfYF3jeyL
	 kPMlkL4shXg2jA2yFQ9L5cGJE6Daq8h9v3TrB2Ei/xms7c8JF+bBCmOce+75A1FtnhWCs
	 rFVnDtoEExaumbpACxCYW0so4ugRGcR+TjqcaMP6cPny7LYEP9uUlDh2bnmsuenC5LOPk
	 Z98CHRdCXB+Ww7rhEmeXhexX59ZrfeWo3zyqCticEroCcZigiWKMfbkgam/GxU33AGg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797979293;
	bh=XijRSwp+NdxhFIq2jUVgSkb3zyAY1udB5SD14QgvhnM=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ueWROcM1FG/MV9qVRQzFNWKu1KiLcDdm6SAoBRMwP0TtNgvihzBS8K+dmZOAYqSEQ
	 SOimII51f0A6Mnnbo9uYoiQAjqSl2t81PqUk3Ia4qS09hOtg3x5R934wVs7fe3i5KP
	 XynoJvtkqKPIM07Ym4yDpDtBnX9H5Pe90epbJYw8sX3gZKBcPhyshuSpgoAgRo6mqD
	 R57WvL4HfMp+DV6U2msEvHx4d5bWH9oRhLpQqBAuRQ7EV+gnq+AViPi2XIHuYcUAWm
	 8y1VqN0mVmFOVyrQD+QbxmEm9ycTSY9NSUZD3inQKnLofh03VWS4oUYx9zW+fIdd7R
	 Y8hpzHjFsfefg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DC5380C04;
	Tue, 22 Dec 2026 22:41:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2EC0B75
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:41:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1420640201
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:41:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T1JwPh0OSC7L for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 22:41:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8BA484019A
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.18;
 helo=mgamail.intel.com; envelope-from=maciej.fijalkowski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=c3PSeyvC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8BA484019A
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797979290; x=1829515290;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=XijRSwp+NdxhFIq2jUVgSkb3zyAY1udB5SD14QgvhnM=;
 b=c3PSeyvCP+Ts+0U3sVYFSPM7RWZmMC/GGa6ty+wl1m0Qsug5zob2OpAu
 Bu0D1aiP8XOFYvaZta1l+WNK3aMqSV+xFIbWso4uXQRmKitp9T8F0ruMj
 T6mSu4HbPTDlJJ2KtuE0lnnc3ZkbVbUyMqcMaOLowEa2Tu++fPbbk2q6x
 Bz8pqJQTSGtp8Mvfe33+5mqzQCghK3fTJHc0cz/16ypnkMz+XoMo9/uT0
 ik6Ml+SURhMUMOKWpDmyUvFl1AcQClw0w1eRQeCTbsV305802IQgespw9
 ieOQjiAshPCZ7r21Npm747aYBc8QE4M6OM36eo5JSoWN7n66xDs3Hjo+Y A==;
X-CSE-ConnectionGUID: 63QzXznRRQi7CdBrF0X9vQ==
X-CSE-MsgGUID: TXYaj4SkT/2McxAQm5uTmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7094463"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7094463"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 14:41:27 -0800
X-CSE-ConnectionGUID: pYaXEie0TGWrJ0Z9w/fttg==
X-CSE-MsgGUID: waHbwyPBTWezX+H93lMXjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19699648"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 14:41:27 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 14:41:26 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 14:41:26 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.39) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 14:41:24 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by IA3PR11MB163182.namprd11.prod.outlook.com
 (2603:10b6:208:54b::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 22:41:21 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 22:41:21 +0000
Date: Tue, 22 Dec 2026 23:41:06 +0100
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
Subject: Re: [PATCH iwl-net] ice: xsk: fix leak of the Rx buffer array
Message-ID: <ayr8goQim7bviVN8@boxer>
References: <20261216231711.8020-2-gsmecher@t0.technology>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216231711.8020-2-gsmecher@t0.technology>
X-ClientProxiedBy: DUZP191CA0041.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f8::20) To LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|IA3PR11MB163182:EE_
X-MS-Office365-Filtering-Correlation-Id: e15aa6cd-b24d-4bf3-3419-08df607cb391
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|366016|23010399003|10067099003|18002099003|22082099003|261009223027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|11063799006|5023799004|56012099006|261028144727099003|260925021911599003|260925021311599003|261102123227099003|260925022911599003;
X-Microsoft-Antispam-Message-Info: DxXNxduYdNwYu67NuZlCKRU0HBmd13eQ1QfTQssW18ylt2l2IjmVlZeaMkcDO8YkrfnD+9tTE0x0RcB4y6l4Ucvwa2IH1uXuaqMwlGpk0x7XUK5PNBQUtuk0kfnMRpc6EtRJNGYvnGtDsyBpEzU9cJ3icGlQHBofktOWbVnmOJqJbLLT+d0Gno2TcGB9YTcGH1FB75hr1yl2MQcetWD8gFN5YluS949wofWsP6Xi2hz4rZU+6k1/A17mMAScxGgv9+dAH0WRFgD5Izb0T+biio7T4Jvl43aeD477XhwG8e0icfv0Gc3xPWaKj1YbnrD3E5KzShKohCkgRG5S+QvdmMVN3lZCuHLbMNtUUaRLaTESL2ZPDa5sPRvj81hUHTc+XOZkBQd0hErw9ssZHYeMwl4OsUMeQTpSUhHU7JF/NL7hV/Wp/cTVC0Psbd3IYKCBgH7BZCFRZ6AxpplC7vKnSDJiSHqpRdsBXLJTwqVw9WelnHqU24Cedhsyb1/ZoY0E+/6aKU0Kmw1QmPixMCm0oLhwFsR25RoS24QUUO712tk9Y5FjqpwM0D+E7MxEbZqrRkMTtEeknOzPpEbkfqNMGwOSeb2JnIWI4fMHPbtep/iRtnBP6avjKXfsSYJrbK4MfG7fHItfVdn0heMgYsC5lXFGJyMb+6/fJ3pnRK7OuTk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB868673.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(10067099003)(18002099003)(22082099003)(261009223027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(11063799006)(5023799004)(56012099006)(261028144727099003)(260925021911599003)(260925021311599003)(261102123227099003)(260925022911599003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3DzALnUtKEw3zvBM6T6To8iPXHplsTGVHCbwZgqmnMHna0AZQ+LdM1gB7GL5?=
 =?us-ascii?Q?7QHj09tWUEwJPjZ54hziHqrFKjK9BfrT2eewm3rq9UJafrtzRbw4B1lDiEV3?=
 =?us-ascii?Q?iHBz+0k6bVTo0uD7EKvmJ8W6uhXLb/k65h3GJfSvyFQ6pJcy4zeVM/beR/hV?=
 =?us-ascii?Q?93kZ4NzB3D3LkLkSGQsevCE1tBYdeVKoRb+981+mU/hho5y7ellFER3AEhkd?=
 =?us-ascii?Q?pzIGKdyY1aC1r1YGMIeovoZ4qvVXu0xleNWJp66FbxIjHxCUBt1r9SBIOWV4?=
 =?us-ascii?Q?EmvgnouwILB2MZcqPSyA1o3P1c4aMrBv8CRYxeCeGgNOWr7mHSPMRJHzmJzU?=
 =?us-ascii?Q?dnhvo7hjPOS4zAkAVirxWdNihw9Eb0rzTTDQWX8YAyzRTRSF+NbTJ9e1tZou?=
 =?us-ascii?Q?HScd9N4Q2xHj+rEJxaG6EuvofOnymo+4N3WyKtt/rryDcGcuT22BQE0k0WDs?=
 =?us-ascii?Q?SuoruTUDImwzChBbjjTpj9xDlJR96ioChnO8VEl4c6IIjPhozoIM/+L2s7RE?=
 =?us-ascii?Q?aSypVC/BThk7eemAoMBhVEHGdZCmWoBH6pq3Q/SX5BoYuj+pg4ka2rvXpBWl?=
 =?us-ascii?Q?CfDiz+UWgk34opgQkw8Wpo0af185NMPhRMwWQ402WDjuPCGvReBvufgjiibQ?=
 =?us-ascii?Q?N0b3Rxg33ZlCxMcPTKsbxDuB8J9egXTUFfk502ItJVOtcAz65DGTVaHTTxqO?=
 =?us-ascii?Q?aHYSKQ5IizzjtrumRfEGKhWEL3wY6v7/UXfKs7As6Ed9uMJ6kDmYvhJWvh/c?=
 =?us-ascii?Q?3nH6mZIfNbsMJ56ZaAQ19+WmbXoTaYZD8QtuYzSGK/EwdjZ4ktIgQ3TghgGk?=
 =?us-ascii?Q?ZhG64IvVS+qqO4QIgrx730N+Ta7KHaym98zYDyIuZJXYrPNIBm8TSbrSwLtQ?=
 =?us-ascii?Q?kdQ41NExAPkwYUTPYBFtVECdFy/KQ5FC3WIl09FRon7IBwxLqCUQit2C+fZQ?=
 =?us-ascii?Q?+B/SFEWafZb7/XSmNKlOeaHDooiOPCt4qg/rZcfzJLj5JdvDicgTrBwuLGsy?=
 =?us-ascii?Q?Bygw/nfDYxTPdOQBokYtGu61gScSX45HSqN4KzReTdn5VbofE6D3TWLsDAgH?=
 =?us-ascii?Q?43eXHBJn7Q2fwr5kFLxi+s61uqe2GHQd9QMW7OHTABtKkIt7LzH0Vgg0LAPl?=
 =?us-ascii?Q?JBXbnwOsEtcY5r9I1Yve8FjWVNbCTmXSUgaB6lhNCAKcAIRHlWtXGdQPDncl?=
 =?us-ascii?Q?fRR8BJqSK/mFZ9r4ATITbdKtA1Rp+AXYA2Lk8Pou7Ea2Yw6VKCshOJW572rS?=
 =?us-ascii?Q?ixNFAachLf9f6OUvX2dVyALI6qWESS/1KlUL6M5CO0xFTeGzsKQ78nEPJDMD?=
 =?us-ascii?Q?3PIuCiWIfjq4fG9sAPwdkEM19VCmq94H/H7zv8zuGapMgiL8r5Ug5xUzwaqw?=
 =?us-ascii?Q?CeSkHDyX5Uia2OiTJHzqC6bITRGMacx8MbFwxcLrhJcSi1HBydYtLY4QclEF?=
 =?us-ascii?Q?eIeyWTgv6O2SWgrYvtX08zlhFaUe9o0UC8ZE+8y1eNqVqH1EktvbgRhRn9tC?=
 =?us-ascii?Q?4PLZfF57UNlvcC8JArkx+iI/RKsjDT832Nbz7cUNW7FJFdED4tvZesvU7QUl?=
 =?us-ascii?Q?RAQ5djyBbOl+cMJ/tSiPbyLRFRfq8KTR14loug2WfbA0tk/DAjKrKAsEt4+M?=
 =?us-ascii?Q?XikYTNKaZ3oT4SMYFskTQbMkA/hL4lfeSccxfdxTWxMWblKbqsmdqk/91ygM?=
 =?us-ascii?Q?6+mHlmWM9V5a4bWkL7Q1PmzMD4fTZ/3qgeAqxrLJHdVHTxJEOeciNUZiyfBS?=
 =?us-ascii?Q?yisxD+8+1zd+yWA0OAorfH/Nw4VkiM0=3D?=
X-Exchange-RoutingPolicyChecked: MIC61DlAtUSbtZF4/Qh/TPqF+O/zi+w71a7TBJnz1lp+S3KctuxzCw1fbxsjMNaQQ7Nkti/yqIlzhcnHjj5RS+w77snvtoILAp7FebwiCfcrP7tZ45PH0Wg61NUnYB7PVbJ3hvyByWbwSfpPF7isnhpwGgWzfvPKhpTlS6FUfr9i+eu1csidY6nOy+kLz/5Hnvic1zw++JavlOzWF0To4YUAYh2KB80WxHAb7a4ppBMc0NvSvNQ3Qk4pi7u4DAclpZLIwIxpnOw8MgLOJS1RyRxWpig7CUngmV3KJhaGdPrQ7exFOH1fLL1d+IQgLmCQd2GO7E84dwLnPPAj5lG49w==
X-MS-Exchange-CrossTenant-Network-Message-Id: e15aa6cd-b24d-4bf3-3419-08df607cb391
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 22:41:21.5936 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H987XHxctAsXGvVU+aTzxHvkVt7zaatx+RcvMtMCnRExbobvieGoGBxVLAVY7FOn1gzvU0HLCJkBaQjOBycIN4RmSMQt51hX3HNvepH7Ouo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB163182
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 04:17:12PM -0700, Graeme Smecher wrote:
> ice_vsi_cfg_rxq() allocates xdp_buf without freeing the old array. It is
> leaked when an AF_XDP socket is bound, as ice_xsk_pool_setup() has just
> allocated one, and each time the interface is reconfigured while the socket
> is open. kmemleak reports:
> 
>   unreferenced object 0xffff88812113c000 (size 16384):
>     __kmalloc_noprof+0x625/0x890
>     ice_realloc_rx_xdp_bufs+0x4c/0xe0 [ice]
>     ice_xsk_pool_setup+0x184/0x710 [ice]
>     ice_xdp+0x13f/0xd50 [ice]
>     xp_assign_dev+0x8fa/0xde0
>     xsk_bind+0x5ca/0x19e0
> 
> Free the old array once the new one is allocated. If that fails, the ring
> keeps the old one, as it did before the commit below.
> 
> Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>

Thanks for catching this. The fix is correct, but I would rather remove
ice_realloc_rx_xdp_bufs() than fixing it. We have a good clean-up
opportunity here.

It is a leftover from before the page pool conversion. Back then,
ice_setup_rx_ring() allocated the rx_buf array and ice_free_rx_ring()
freed it, so the zero-copy array had to be swapped in and out when a pool
was attached or detached; see:

617f3e1b588c ("ice: xsk: allocate separate memory for XDP SW ring") and
7e753eb675f0 ("ice: Fix DMA mappings leak").

Since 93f53db9f9dc, rx_fqes, which shares a union with xdp_buf, is created
in ice_vsi_cfg_rxq() and destroyed in ice_clean_rx_ring(), so there is
nothing left to swap with. xdp_buf can simply have the same lifetime:
allocate it in the XSK branch of ice_vsi_cfg_rxq() and free it in
ice_xsk_clean_rx_ring(). When the queue pair is running,
ice_xsk_pool_setup() reconfigures it through ice_qp_dis()/ice_qp_ena()
anyway, so it does not need to touch the array at all.

Something like below.

diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
index 3c44e112acf9..2517104115ea 100644
--- a/drivers/net/ethernet/intel/ice/ice_base.c
+++ b/drivers/net/ethernet/intel/ice/ice_base.c
@@ -666,10 +666,6 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
 	if (ring->vsi->type == ICE_VSI_PF || ring->vsi->type == ICE_VSI_SF ||
 	    ring->vsi->type == ICE_VSI_LB) {
 		ice_rx_xsk_pool(ring);
-		err = ice_realloc_rx_xdp_bufs(ring, ring->xsk_pool);
-		if (err)
-			return err;
-
 		if (ring->xsk_pool) {
 			u32 frag_size =
 				xsk_pool_get_rx_frag_step(ring->xsk_pool);
@@ -688,6 +684,11 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
 
 			dev_info(dev, "Registered XDP mem model MEM_TYPE_XSK_BUFF_POOL on Rx ring %d\n",
 				 ring->q_index);
+
+			ring->xdp_buf = kzalloc_objs(*ring->xdp_buf,
+						     ring->count);
+			if (!ring->xdp_buf)
+				return -ENOMEM;
 		} else {
 			err = ice_rxq_pp_create(ring);
 			if (err)
diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethernet/intel/ice/ice_txrx.c
index f971e35fc8e7..bea881accf66 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
@@ -593,10 +593,6 @@ void ice_free_rx_ring(struct ice_rx_ring *rx_ring)
 
 	ice_clean_rx_ring(rx_ring);
 	WRITE_ONCE(rx_ring->xdp_prog, NULL);
-	if (rx_ring->xsk_pool) {
-		kfree(rx_ring->xdp_buf);
-		rx_ring->xdp_buf = NULL;
-	}
 
 	if (rx_ring->desc) {
 		size = ALIGN(rx_ring->count * sizeof(union ice_32byte_rx_desc),
diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
index 0c1ce3e86a45..e60271a0f64f 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.c
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
@@ -161,31 +161,6 @@ ice_xsk_pool_enable(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
 	return 0;
 }
 
-/**
- * ice_realloc_rx_xdp_bufs - reallocate for either XSK or normal buffer
- * @rx_ring: Rx ring
- * @pool_present: is pool for XSK present
- *
- * Try allocating memory and return ENOMEM, if failed to allocate.
- * If allocation was successful, substitute buffer with allocated one.
- * Returns 0 on success, negative on failure
- */
-int
-ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring, bool pool_present)
-{
-	if (pool_present) {
-		rx_ring->xdp_buf = kzalloc_objs(*rx_ring->xdp_buf,
-						rx_ring->count);
-		if (!rx_ring->xdp_buf)
-			return -ENOMEM;
-	} else {
-		kfree(rx_ring->xdp_buf);
-		rx_ring->xdp_buf = NULL;
-	}
-
-	return 0;
-}
-
 /**
  * ice_xsk_pool_setup - enable/disable a buffer pool region depending on its state
  * @vsi: Current VSI
@@ -196,7 +171,6 @@ ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring, bool pool_present)
  */
 int ice_xsk_pool_setup(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
 {
-	struct ice_rx_ring *rx_ring = vsi->rx_rings[qid];
 	bool if_running, pool_present = !!pool;
 	int ret = 0, pool_failure = 0;
 
@@ -215,10 +189,6 @@ int ice_xsk_pool_setup(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
 			netdev_err(vsi->netdev, "ice_qp_dis error = %d\n", ret);
 			goto xsk_pool_if_up;
 		}
-
-		ret = ice_realloc_rx_xdp_bufs(rx_ring, pool_present);
-		if (ret)
-			goto xsk_pool_if_up;
 	}
 
 	pool_failure = pool_present ? ice_xsk_pool_enable(vsi, pool, qid) :
@@ -925,6 +895,9 @@ void ice_xsk_clean_rx_ring(struct ice_rx_ring *rx_ring)
 		if (ntc >= rx_ring->count)
 			ntc = 0;
 	}
+
+	kfree(rx_ring->xdp_buf);
+	rx_ring->xdp_buf = NULL;
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.h b/drivers/net/ethernet/intel/ice/ice_xsk.h
index 5275fcedc9e1..cf56222c6052 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.h
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.h
@@ -22,7 +22,6 @@ bool ice_xsk_any_rx_ring_ena(struct ice_vsi *vsi);
 void ice_xsk_clean_rx_ring(struct ice_rx_ring *rx_ring);
 void ice_xsk_clean_xdp_ring(struct ice_tx_ring *xdp_ring);
 bool ice_xmit_zc(struct ice_tx_ring *xdp_ring, struct xsk_buff_pool *xsk_pool);
-int ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring, bool pool_present);
 void ice_qvec_cfg_msix(struct ice_vsi *vsi, struct ice_q_vector *q_vector,
 		       u16 qid);
 void ice_qvec_toggle_napi(struct ice_vsi *vsi, struct ice_q_vector *q_vector,
@@ -76,13 +75,6 @@ ice_xsk_wakeup(struct net_device __always_unused *netdev,
 static inline void ice_xsk_clean_rx_ring(struct ice_rx_ring *rx_ring) { }
 static inline void ice_xsk_clean_xdp_ring(struct ice_tx_ring *xdp_ring) { }
 
-static inline int
-ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring,
-			bool __always_unused pool_present)
-{
-	return 0;
-}
-
 static inline void
 ice_qvec_cfg_msix(struct ice_vsi *vsi, struct ice_q_vector *q_vector,
 		  u16 qid) { }


Could you send this as v2?

Tomorrow I will take it for a spin on my side and run the xsk test suite
against ice setup, your tests would be much appreciated as well.

Thanks,
Maciej

> ---
> AI assisted (Opus 5.5).
> 
> Independent of the AF_XDP zero-copy series, can be applied in any order.
> 
>  drivers/net/ethernet/intel/ice/ice_xsk.c | 13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
> index 0c1ce3e86a45..22d466edf61f 100644
> --- a/drivers/net/ethernet/intel/ice/ice_xsk.c
> +++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
> @@ -173,16 +173,17 @@ ice_xsk_pool_enable(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
>  int
>  ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring, bool pool_present)
>  {
> +	struct xdp_buff **xdp_buf = NULL;
> +
>  	if (pool_present) {
> -		rx_ring->xdp_buf = kzalloc_objs(*rx_ring->xdp_buf,
> -						rx_ring->count);
> -		if (!rx_ring->xdp_buf)
> +		xdp_buf = kzalloc_objs(*xdp_buf, rx_ring->count);
> +		if (!xdp_buf)
>  			return -ENOMEM;
> -	} else {
> -		kfree(rx_ring->xdp_buf);
> -		rx_ring->xdp_buf = NULL;
>  	}
>  
> +	kfree(rx_ring->xdp_buf);
> +	rx_ring->xdp_buf = xdp_buf;
> +
>  	return 0;
>  }
>  
> 
> base-commit: f998ab28f0c6bbb102422bdec090ed008ddc5103
> -- 
> 2.47.3
> 
> 
