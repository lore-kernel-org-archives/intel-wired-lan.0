Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51022606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 15:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CnDYfVnH;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gss+y7wN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33E6180AA0;
	Tue, 15 Dec 2026 15:06:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rfwi68Dk1bbc; Tue, 15 Dec 2026 15:06:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6253E80A70
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797347215;
	b=qVeOMTbpvm8+42bPq6e7i2zgsGkAnywTZ1mcYX3SYc0R9PZ9ijTxbZzdS8BH/A/lhXkk
	 AGlmK5iGg/ywbASVa4MaZ3WpHCZJ/EOpZGI93OzmyQOV6SaXMr3TtxiRLLunzkXN4H0gg
	 GmqO3sQShlmaucB1CF0tgvACQfrI8JS7TwRD6dLYfyj9fjPB/I0SyQE/2J4ppxlgWOSOB
	 c8o39Q8aUr1J3v88AKyeLazAA2VqmN2yylIwtUTP4TQwKSVq3SeMn1bqPIHsTSUSpxCUV
	 XoloiSxtzm46TIXIk1BVW3u2nT61TkWcXV+sabRISkZ3kTobbE9ssIDryVWyyV8uNxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347215;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jjN756IdQTuhs8Wyl4Kd6GffaqLzxu/xagHs/atqIZ0=;
	b=AQnDh1nQ8g6pLaTvD59+FOjDC4UOZoAjlBwk5vOqZLDMU4m7EO8pEiWSMFEo4Qs1BxvN
	 oL5ae/B6IZ9hjEDpm6hy0fvHUyUSvrMaUhP8rkgOhBEJL79oogDAOglUwBhr3AgBt7qhI
	 3XlBnRpPLZHHfHHShVrhVBcmJv0ALH1cCO1ecKl3my3tsbOB8tcg+EiQymUT7ZWXOcRqV
	 Ew4RigJjHvALXFE9gzJRI5x1YRuAkELaC36DFFuYjyAF1xA/C+6T6Ofx66yViBqQZoF5x
	 Hyf4QJFJoWaARlA6dChGg0JbZDpxn+t/rnZjSg3oBkKF2wlfFPRBatkIubwjFFTfvBg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797347215;
	bh=jjN756IdQTuhs8Wyl4Kd6GffaqLzxu/xagHs/atqIZ0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CnDYfVnHMUw39MvnpsETLJlW+OqEe9FfrBKdkNn1duXHvmVuHN5BpvxOOStLeBLPL
	 XDf9lvexZczlULH4a+qcbzqao7w4Bcwj+1XObhCcPaJ6a5iL2QPby8O00OY2RvqOIx
	 /UDTVfRNi9K13E4NA5jvaR4P8RDkjpJ48izPpLf7maPFk5Av9VTWA6yJh7HfhqKuy0
	 IyZZKqD8iQoUGFgVyCAo99TCYmnvwnW5JwCyNkSx0pffbggy53jmUPzup8AZToFoT/
	 MxKjZoqvkjag1rIs+ZuQPnuE0zZ4dtIFokwwzERTiRYCDrjJ4SmjTOffEwPcqhi63f
	 zAKq/cA3wNvKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6253E80A70;
	Tue, 15 Dec 2026 15:06:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CB336372
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B122B60A5B
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gE_upRKG2Y2x for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 15:06:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9D2F8608BF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Gss+y7wN
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9D2F8608BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797347213; x=1828883213;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=jjN756IdQTuhs8Wyl4Kd6GffaqLzxu/xagHs/atqIZ0=;
 b=Gss+y7wN8wCKaU5GtCDgutzjqcsGyKUJXUeQ2m4Xl+bBRhhRqo3hBW/r
 5wmYX9VWPQZ+L70YxL+G/5EVFhMAvdYIegX6A5BsbIdcfLUIs8Tp/ZklU
 J9oma5f/1m2jPkSJBVsPOxrYPXW/3Ic8qZQqQib/xI72orX36BNr/GxUN
 appsCbGSwPh1GOA4RbW1rF/Awh+mHCguEzJhF0E5sNSwD9BaMKWqX0cWO
 qEydGCWjpTarZ5KRliO9htIk1FcORlCNO288EfK8s9Kf3NQTTIKo4BzDw
 EQ71C5pQ0M1pTj0UxQfL+OXd7j1mPCD29NShCvBN/0PP6ZZYPVEY5D97v g==;
X-CSE-ConnectionGUID: IHvnn0VSQwaAng7SiWPxUw==
X-CSE-MsgGUID: ycwFHRt+TSCl5bNnBY6W5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6328598"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208,223";a="6328598"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:06:22 -0800
X-CSE-ConnectionGUID: f8sbVa/uR3+P5qlqrJu1Ag==
X-CSE-MsgGUID: rgXoe/iYThCFarexRzP4aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208,223";a="17698855"
Received: from newjersey.igk.intel.com ([10.102.20.203])
 by fmviesa010.fm.intel.com with ESMTP; 15 Dec 2026 07:06:21 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH iwl-next v5 0/4] idpf: add flow-based XDP fallback for FWs
 without Tx FIFO support
Date: Tue, 15 Dec 2026 16:05:19 +0100
Message-ID: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From the first days of XDP implementation in idpf, it relied and
worked solely on top of the queue-based scheduling Tx mode, which
basically means simple FIFO. However, turned out not every firmware
supports this mode and XDP doesn't work there at all.

Start with some good Sashiko findings. One empty XDPSQE which idpf
requires is always reserved only in XSk xmit code, but not in the
rest of cases. XDPCQE parsing can end up with partial reads on BE
systems. XDPSQ configuration code can pass out-of-bounds values to
cpu_to_mem() or just offline CPUs.

Then, introduce the flow-based fallback for all XDP paths which is
always supported by any FW. The actual implementation is selected
during XDP program setup basing on the caps that the FW advertises,
so that firmwares that already work correctly won't get performance
regressions the fallback brings.

Alexander Lobakin (4):
  idpf: always reserve one empty descriptor on XDPSQs
  idpf: enforce strict ordering on BE when reading XDPCQEs
  idpf: robustify optimal NUMA node ID picking when configuring XDPSQs
  idpf: add flow-based XDP fallback for FWs without Tx FIFO support

 drivers/net/ethernet/intel/idpf/idpf_txrx.h |  18 +-
 drivers/net/ethernet/intel/idpf/xdp.h       |  60 +++++++
 include/net/libeth/xdp.h                    |  13 ++
 drivers/net/ethernet/intel/idpf/idpf_txrx.c |  19 +-
 drivers/net/ethernet/intel/idpf/xdp.c       | 182 ++++++++++++++++++--
 drivers/net/ethernet/intel/idpf/xsk.c       |   2 +-
 6 files changed, 268 insertions(+), 26 deletions(-)

---
From v4[0]:
* 0003: robustify cpu_to_mem() even more: only call for online CPUs,
        otherwise use cpumask_local_spread() to find the nearest
        that is online.

From v3[1]:
* new fix (0003): fix out-of-bound cpu_to_mem() when nr_cpu_ids is
  lower than the number of XDPSQs (Sashiko).

From v2[2]:
* new fix (0001): fix already existing issue with not reserving
  a required free Tx descriptor in case of XDP Tx, xmit, and XSk Tx
  (Sashiko);
* new fix (0002): enforce strict ordering when parsing XDPCQEs on
  Big Endian (Intel's Sashiko);
* rewrite the bitmap set-reset implementation from scratch to fix
  fix S/G: HW generates a completion per packet, not per descriptor
  (Sashiko);
* fix excessive allocations, possible pointer overwrites, and corner
  case static key imbalance when setting up XDPSQs (Intel's Sashiko).

From v1[3]:
* rework static key management: move to idpf_xdpsqs_{get,put}() to
  avoid refcount imbalance issues as .ndo_bpf() is not always called
  in pairs (hardware reset etc.) (Sashiko, Intel's Sashiko);
* don't zero the whole pending window but only the frames sent since
  the last batch to avoid missed OOO completions (Intel's Sashiko);
* micro-optimize idpf_xdpsq_set_rs{,_fb}().

Sorry I've had health issues for the last year. I hope I'll be
restoring my usual "usefulness" (reviews, submissions) on
the LKML bit by bit.

[0] https://lore.kernel.org/intel-wired-lan/20261130171120.2847833-1-aleksander.lobakin@intel.com
[1] https://lore.kernel.org/intel-wired-lan/20261119140938.1363722-1-aleksander.lobakin@intel.com
[2] https://lore.kernel.org/intel-wired-lan/20260818155101.2416665-1-aleksander.lobakin@intel.com
[3] https://lore.kernel.org/intel-wired-lan/20260708151327.1091570-1-aleksander.lobakin@intel.com
-- 
2.56.1

