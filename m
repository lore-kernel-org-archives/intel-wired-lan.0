Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98403606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 01:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nB0WpDFK;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BfBBahbK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7805580DB1;
	Sat, 12 Dec 2026 01:37:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6H6UlH0u01PX; Sat, 12 Dec 2026 01:37:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AFDEB81127
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797039441;
	b=cvwaGjp+/5gVlqPG4NGYE8nhrRbp3ep/3lnpQ0rnq53vekNZqlLitB6UMiy8ScR7PX/j
	 qdbwYi+iHYlJwwY3TzKTSo0BHWUm/4CJ1JGWXaWkaEQTE5+Jg3cbbgDkkqruwJw3N0ZRU
	 YNca2w/O5mSrRfMhAVoUZXaZ3MrAJyVJfOBlS7KYqqYtclLPqPuq4TbIdIoRHWyUbN91P
	 SCw3pFNcSXE5ZOeXB7n3k+TUMByNvK+AUJRkQfS7Ac6kkrIit3coV8XtLf3emMeBrBE69
	 KIRVTWpEfzv37MItqeIy/BV0Pn0WQV1ds6yX7r06ZIFAMa5eoDKXfMBHNgKp9o8BpXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797039441;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=W330AI0Ttvt/yG0qB9xwn3t3ij1w15GevXf+fkUfTbk=;
	b=aSMriiUK9DHQ0iVs9gO1G3skTs0JZLelZJTXu4wizPladkjj9s6glW1d81LLKJuj/lTB
	 IsNTzywszY6/5wEuz3C3k4e6qncSM4s/JJRZwu3Jx0+l9WfxtmdGlEN2lR3BEcvj8hMdr
	 lhJMDpPyQw14Hp+qZ+LDLmngnFqbpYaBJBgy5PITbR8sm+MyNfIoRP1byEtZTpisKVx5a
	 TRZ19iwzcB/A+QurzSkPQlcTSrbwq7JXhhf0VIlj7NY9ttUujBroWwggY1mJJNekLsDyq
	 9L21d3vge2ad5iZL9t1WLydJLXd5fNkV0zkhOGSwoxK6Tu48ihHK7J7hIQzRvTMfyKA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797039441;
	bh=W330AI0Ttvt/yG0qB9xwn3t3ij1w15GevXf+fkUfTbk=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nB0WpDFKKuevtuQFaLEmYVVxyACF1glCdoCwHmXHZGONpVYyOXliQTPA7m5k7yg4R
	 8ukq6XFkc97IMMr4FdmhVhZp75auTIYKNtbwCkQQ2/M5EN+VdiEboO6UILLgf1fFvM
	 Xquyc/GSQnswfA+PmfRdojvuO2LMTTc52mdSjpHpVMWJjyr6XmNLdnALESv6HPQSgm
	 YKdfQk7EVFX79q0ccWbskW/urauCgKt3UJNHUL3Wh8XT5rObp7WyBouOB0+g4E7Qs2
	 dulSIcBvZLRgVLBfEDpgTeF+2VbhbTN8QdIQLpkFkW4sgubc+MObiOXkolLNmTuIw5
	 vhEq6YigvRynw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AFDEB81127;
	Sat, 12 Dec 2026 01:37:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E10EE364
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:37:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DF25B606EC
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:37:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lvBNKr2lShmm for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 01:37:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AD4C6606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=joshua.a.hay@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=BfBBahbK
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AD4C6606A2
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797039439; x=1828575439;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=W330AI0Ttvt/yG0qB9xwn3t3ij1w15GevXf+fkUfTbk=;
 b=BfBBahbK1lT4/9emnpJqcd6Uj1dJKRA9sNOJ8UygoDSfx6W2c3PbRxHS
 bWlriT8DBwcNNaniue1joAYCcUezVkktrGBntYqq1ccaeFgVrY7UayY10
 bAMPtAEa4hKRBppA7i+Oncc8fZR6jt/PBWHJbZ4ljVNcjJoWFbgiNI4aq
 tMBykkOSN10feG39X6327Aw3IBlL7FFf//elX2m4Eqx2435mNG3Qenqan
 PS19qRdyjXdhIELYCptc0d2jv2D+isg+7CsKsQV36oCyPc+CFxfEyp/h/
 DkyXw5fh+7lic7+A2dsv6Y0pWs4P0/XLBCrckrs7Y3oowOwQbQGBiTuM9 A==;
X-CSE-ConnectionGUID: kngrmm1mRnieBHoBjL1Nyw==
X-CSE-MsgGUID: tUeo0H+dS+Kbu+MYyg3Iuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5994190"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5994190"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 17:37:16 -0800
X-CSE-ConnectionGUID: rmGTpQ6GTQujIrSZFNCYkQ==
X-CSE-MsgGUID: vFm1GA1GQHi6lZshbmwf+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="15814347"
Received: from dcskidmo-m40-v2.jf.intel.com ([10.166.80.33])
 by orviesa004.jf.intel.com with ESMTP; 11 Dec 2026 17:37:16 -0800
From: Joshua Hay <joshua.a.hay@intel.com>
To: intel-wired-lan@lists.osuosl.org
Subject: [PATCH iwl-net v3 0/2] idpf: fix vector exhaustion and hardcoded
 queue limits
Date: Fri, 11 Dec 2026 17:35:25 -0800
Message-ID: <20261212013527.758496-1-joshua.a.hay@intel.com>
X-Mailer: git-send-email 2.49.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When idpf is loaded on a high core count system, interface bring up
might fail either because of vector exhaustion or because the driver is 
trying to manage more queues than it was hardcoded to handle.  This
series increases the minimum vector requirement and gracefully fails if
not enough vectors are available. It also removes hardcoded queue limits
and uses the values provided by the firmware.

The first patch addresses an issue where the first vport to come up can
hog all of the vectors. Previously, one vector was left for the
remaining default vports, but the NOIRQ vector was not accounted for.
It would grab the last vector and leave none for the data queues,
resulting in a divide by zero when the driver tried to calculate how
many queues per vector.

The second patch addresses an issue where either the
netif_get_num_default_rss_queues returns more than or the user requests
more than than hardcoded limit (assuming control plan also provided more
vectors). The queue register and ID arrays were capped at 256, meaning
the extra queues would not be configured with their registers and IDs
properly, thus failing initialization.

v3:
- Patch 2: guard against NULL queue array derefs in error path and other
  minor cosmetic cleanup

v2:
- Patch 1: Preserve the LAN vector minimum when reserving RDMA vectors.
- Patch 2: Add cacheline group macros to keep num_completions_pending on
  separate cachelines.

v1: https://lore.kernel.org/intel-wired-lan/20261207194411.262917-1-joshua.a.hay@intel.com/T/#t

Joshua Hay (2):
  idpf: bump req minimum vectors and fail gracefully if not available
  idpf: remove hardcoded max queue limits

 drivers/net/ethernet/intel/idpf/idpf_lib.c    | 16 +++--
 drivers/net/ethernet/intel/idpf/idpf_txrx.c   | 34 +++++++++--
 drivers/net/ethernet/intel/idpf/idpf_txrx.h   | 15 ++---
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   | 60 +++++++++++++++----
 4 files changed, 97 insertions(+), 28 deletions(-)

-- 
2.49.0

