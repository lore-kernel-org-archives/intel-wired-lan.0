Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C509E606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 06:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ecVwA2g8;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=NtGuFODF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F573406E2;
	Sun,  6 Dec 2026 06:51:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lPInaQdNwYPP; Sun,  6 Dec 2026 06:51:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D4CB1406DB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796539906;
	b=QiaH1Ebbp+3wqNXr9BhggCf8qyZKjTc9v+dUl0arr6hOKzB+NlHMBt6FXXfGjbnA0o+z
	 FgA6buY+lywrOPvC5Ui1QH0GSYL7FvJZ9wW7WO52N0g4rFIXVBdSRL124w4KShMX7Fz2q
	 9glSH7tb7k5hGkhbcD5vwy18uvly8m+U4BPBHvlGUGKcR6JAFgN7Ua+4mpDEbUjOsSx8F
	 yqc16doHF4TKT33PuToInCqFQtd9+hGkHXYQD04ijzlvELWgbCUaVqadrOh+oewj517fz
	 3dK61oEcRMu5yS8QOc1udTSWxv0UveHHNA1zfjV/URdIiHpF6/S6EfcQ4neC3mX+Hjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796539906;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IPAS-Result:
	 IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:X-Talos-MUID:
	 X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:Received:From:To:
	 Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rJGUc0Jk+XcWC3C3/dShxuubGCiCZoiiJm/inmic/G4=;
	b=M4ra9Qa4JOBwJnsODgQ/GOxYocHMiwgt8HWu16ONC3CvLq5z6qzIwJLUWqViejhTEBcE
	 9EUPJAMPIamMKtSx2BoTQj6ahn92naZkDHfNFFl7DgkL64zAATEZ3i8nwFvnoi6+pun6s
	 FL/OVo75AEZ2GkhwufzOmRFNfSw9eyeMoQ+Md8sHKkqWnFLneM56ccoTxa02xoxq9lI7B
	 gr2lny/RxSkD9asQVUPpFhFLW3ClbHzJ2Z2/iClJYE80DQO7SOxbvsXZGPoTmcpKnAn+E
	 W4SCeiglXaAvf0TKZB0tmcEcZ9IY3UCRyu7RtZ697txFCamTr26MZh/6/434jonvmcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796539906;
	bh=rJGUc0Jk+XcWC3C3/dShxuubGCiCZoiiJm/inmic/G4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ecVwA2g8lVs8kE1rg3aJnroQCSIXvIJV+P38Cb5G8k4b0QKtvV74yXga/xxiHhyTl
	 QnR2kZ9RmObdBgWObCk/EvWijuxK6mlmhvwZfB0H+q6akmaN56/ebxQZ14vx6LzDnE
	 0Chbq4h+dZ5dzwO5z7Cns5IFJiHEI2rznziADxFdFMfXEhfwYDTiOttdELFRc5uSwF
	 fiDj4S0CLaGNJwxUSlksy8vBPjvo1fnx+Ou5u4ZYy7csOROeMLGjUtB/IvTDKzZjia
	 nPTkN7A9JvJHzwFwVA6lWLqPD3ycsdfTAR112LHxmIkts08iPxfVyeKdqEo0E0gACo
	 q0p5xVObopyGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D4CB1406DB;
	Sun,  6 Dec 2026 06:51:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 17132158
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 06:51:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1448860618
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 06:51:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y-NLnZ-fQbZt for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 06:51:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5804F60612
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=173.37.142.89
X-Greylist: delayed 64 seconds by postgrey-1.37 at util1.osuosl.org;
 Sun, 06 Dec 2026 06:51:42 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256
 header.s=iport01 header.b=NtGuFODF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=173.37.142.89;
 helo=alln-iport-2.cisco.com; envelope-from=adiyenga@cisco.com;
 receiver=<UNKNOWN> 
Received: from alln-iport-2.cisco.com (alln-iport-2.cisco.com [173.37.142.89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5804F60612
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 06:51:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cisco.com; i=@cisco.com; l=1513; q=dns/txt;
 s=iport01; t=1796539903; x=1797749503;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=rJGUc0Jk+XcWC3C3/dShxuubGCiCZoiiJm/inmic/G4=;
 b=NtGuFODFJuKE4q7aIAAdO5iVCaUqTAlTEFZn5FatxtQkhM3Fn9WgddMP
 Srf1Tcem/QYS9yLEiDSDbBmk/LKzctqbUNVH/BVkxCsqm3L5rzxWN5bN5
 3zM1SblvkVsV7uRdhojWYrapT84OzU2aDThN1iIDmHCNeum91nNBHmKmZ
 tzR+PnDE1LnKVNOCW9xU0w6BZN/VXs2+dTJIR+wqexR9ptfyqtVyGQXG0
 XzSCx+J90endsQu2inlOU43XDFZNUezEsBlriwIPdo8tn6VHMH/tCnysF
 vdjGkSpXADixsrhQuHeFbT8j1Bl/BxXwadbPJqvEiKcaR8xj/bxd0mje4 g==;
X-CSE-ConnectionGUID: +Parl2MJR+6fdNx/dSwB0Q==
X-CSE-MsgGUID: ui8j5ayzSxuv/gZsBIgDgQ==
X-IPAS-Result: =?us-ascii?q?A0BfAwBmBBVr/5EQJK1aHgEBCxIMggULhC1CSZZNA54qg?=
 =?us-ascii?q?X4PAQEBD1EEAQGFBQKOJAImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBA?=
 =?us-ascii?q?QIBBwWBDhOGXJASAQEBAQIBJwsBRgULCxguVhEIgwKCTicDuhWBeTOBAd5Jg?=
 =?us-ascii?q?XQVgTiNaXYbhGMnFQZ9gRCEEDE+hB9xhXkEgiJ6EpAviXJICoEUA1ksAVUTD?=
 =?us-ascii?q?QoLBwWBJUMDNRIqFSNLBS0dgSM7FxF2GwYFEiAqQENbgRKBA1uBKyZdAQIfR?=
 =?us-ascii?q?C0VgXYCglGBI10CAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDFsMC?=
 =?us-ascii?q?xoFGkcIAgsCDHIoERATHRwkLwUXJjwbB4EMJx0bFw4CKAYVIQuBCxoFB2YYD?=
 =?us-ascii?q?UgRLDcVGQQ+bgeVGoQ1glaTKJJEgTifXIQtoWAaM4QEjRSZW5kIo3dohGuBa?=
 =?us-ascii?q?DyBWU0jFYMiUxkP33k9NT8HAgcPApIEgW8BAQ?=
IronPort-Data: A9a23:Off8O61R+OcSHmZ3W/bD5bxxkn2cJEfYwER7XKvMYLTBsI5bpzUPz
 2AbWGnSMv2JNDGjKIxyOYqz80gD75CGx9FnSQdt3Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX6
 Lsen+WFYAX7gmQsbDpNg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGT3k/J4lC38RNQj9A+
 doIbzw2cTrbvrfjqF67YrEEasULJc3vOsYb/3pn1zycVaZgSpHYSKKM7thdtNsyrpkRRrCFO
 YxAN3w2MEmojx5nYj/7DLo3kOa5i3/wehVTqUmeouw85G27IAlZgeGwYYCLJYzXLSlTtluZ9
 mCb9nXrOQEHKpuQ+yGv032AidaayEsXX6pXTtVU7MVCjFSNy2k7BBQIWF6/pvelzEizR7p3N
 E0Q/icrp4A980ukStS7VBq9yFaNuhMfQNNWH/d87AaO1qvT5QGHLmkCUjNFLtchsaceTDo21
 liPjpXtQzpgrayYT1qc8KuZqXW5Pi19BW0LbigOCwZD4NTnpIwpphPJUttnVqWyi7XdGzz82
 SKHrm48jroSgMoQ1KST/FbbjjbqrZ/MJiYv7wveWiS/6QZwYom6fI+pwVnd8ftEao2eSzGps
 XQZnsGM4fwmDpyXkiGJBuIXE9mB5OuPORXfjERpEp1n8C6ik1aie5xd5HRhJV1kPoMAcDnBZ
 E7IpRgX44ROO2CuK6htbOqZAsIm16X/VtLoSvzZcPJKf553MgSHlAl2bESd2WHFikUgkagjf
 5ycdK6EC3sGBal55CS5Sv1b0rIxwC06g2TJSvjGIw+P2L6aYjuRDLwCKlbLNrB/56KfqwKT+
 NFaXyeX9yhivCTFSnG/2eYuwZoidBDX2bieRxRrS9O+
IronPort-HdrOrdr: A9a23:4JKdt6Hd9RoB16wqpLqEyMeALOsnbusQ8zAXPo5KJSC9Ffbo8/
 xG88506faZslwssTQb6LO90cq7MBbhHOBOgLX5VI3KNGLbUSmTXeNfBODZrAEIdReSygck78
 ddWpk7LsHsBl5nisu/ygy5H9E8hOSjysmT9IDjJ7MHd3ASV0mmhD0JbDqmLg==
X-Talos-CUID: =?us-ascii?q?9a23=3AwJlgkWrmwUKy7E9bx5j/a5vmUYMde2fZllLyGQz?=
 =?us-ascii?q?mB2pPWPqZckC6oJoxxg=3D=3D?=
X-Talos-MUID: 9a23:qyc7/QkWvLulAgmJhZ+hdnp/NZdqvq2/GnsdjItBtPufHw1/Fzik2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,81,1794873600"; d="scan'208";a="915926785"
Received: from alln-l-core-08.cisco.com ([173.36.16.145])
 by alln-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 06 Dec 2026 06:50:36 +0000
Received: from bgl-ads-6462.cisco.com (bgl-ads-6462.cisco.com [173.39.34.78])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by alln-l-core-08.cisco.com (Postfix) with ESMTPS id 9010A1800047C;
 Sun,  6 Dec 2026 06:50:32 +0000 (GMT)
From: Aadityarangan Shridhar Iyengar <adiyenga@cisco.com>
To: anthony.l.nguyen@intel.com
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 jedrzej.jagielski@intel.com, jacob.e.keller@intel.com,
 aleksandr.loktionov@intel.com, rafal.romanowski@intel.com
Subject: Re: [PATCH net-next 5/5] ixgbevf: Warn when mailbox API negotiation
 fails
Date: Sun,  6 Dec 2026 12:20:29 +0530
Message-Id: <20261206065029.2209689-1-adiyenga@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <179651085969.3148.7211491571062117923@kernel.org>
References: <179651085969.3148.7211491571062117923@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS; bgl-ads-6462.cisco.com [173.39.34.78];
 TLSv1.3; TLS_AES_256_GCM_SHA384; 256
X-Outbound-SMTP-Client: 173.39.34.78, bgl-ads-6462.cisco.com
X-Outbound-Node: alln-l-core-08.cisco.com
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 22:47:39 +0000, netdev-bot+sashiko@kernel.org wrote:
>> This is a diagnostic improvement only; negotiation, fallback and recovery
>> behavior remain unchanged.
>>
>> This is a diagnostic improvement only.
>
> This isn't a bug, but the second sentence repeats the first paragraph and
> looks like an editing leftover. Could it be dropped?

Agreed, that is an editing leftover and should be dropped.

>> +	if (api[idx] == ixgbe_mbox_api_unknown)
>> +		netdev_warn(adapter->netdev,
>> +			    "Mailbox API negotiation with PF failed: %d\n", err);
>
> Will this printed value be misleading?
>
> The err value never holds a kernel errno.

[...]

> Since the goal of the patch is easier diagnosis, could the message say that
> this is a driver code, or translate it to an errno or a string?

Agreed. err holds an IXGBE_ERR_* value, not an errno, so the message
should make that explicit.

> The other messages in ixgbevf_sw_init() use dev_info(&pdev->dev, ...).
> Would dev_warn(&adapter->pdev->dev, ...) give clearer output here, including
> on the later ixgbevf_reset() path?

Yes, the first call happens from probe before register_netdev(), so
dev_warn() on the PCI device gives clearer output and matches the other
messages in ixgbevf_sw_init().

Tony, since the series may need a respin anyway, I can send a v2 of this
patch addressing the above, or a follow-up patch on top if you prefer to
keep it as is. Please let me know which you prefer.

Thanks,
Aditya
