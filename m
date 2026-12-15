Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0009E606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FjEItjRk;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P92fgjm9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CFC6260B10;
	Tue, 15 Dec 2026 19:15:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VR59MKigOFNv; Tue, 15 Dec 2026 19:15:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1D2B160DBB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797362138;
	b=k6K9pTRKWOCARX5XhGvGlQEwkqc6VSurg/bhl/gqCIN8QEaioSk/a+Hxr6gg/slgfO2p
	 6JlplIXlXJh0voNkuKcK36+dK4MoukhsjMgPJz7nvo4rt1eqenp0gXNQ8bdCLrzDAWyyz
	 DyqaQeR7RXpXa1vgBt2qYufiG3KPK9FQ21yLOlfajBj2cEmxHDNzxAFHCep9s/wGWCuVp
	 uQ0Sh0Cl9Vav+0BGf1u42LxKRpeFhoUG8IW0Q4/OVQ0BasUtRKlrpaiTsgPhh4nhCxbeE
	 Vn8P1Cgn+uj5i8WqVOO1ThfYLjhY34q+YV6IjA5uLYa2mhn7qR1BN8TMELni40hA54A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362138;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DMptpofoPipAOST0z5AaA9eTzHlmdt8NhlJpbOmi328=;
	b=O8F3lSXB7acXDsavrPmb6QANkXnD4LFQDyqkRAOfAOT4+9i5irHf9xahmaX5QOEOdeo5
	 GcnAAoGiGVn5jtqh8qs9LSEOLkheWiqe/QgaYXhoQVJkd/zoSRIUVyyHHiTocFUFM+QbE
	 NBeBseff3jgibUPvGANXB6ZJBK68bP7o+E30uc7eZ5rpt9k/KmCCMl/W9DmhvzHJaCPmR
	 nt254fNu8v8L8pk78umKOLKhxCsirlhSOMRIFV5i5H0HnOJ14OquUdGHBL+rtA2pyiygu
	 vuZzy8u9pk7pVrciu57lIqJnx4szC11r0gc3hsDFecYux6fJWW+p2NCzSn7sZsiHToQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P92fgjm9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797362138;
	bh=DMptpofoPipAOST0z5AaA9eTzHlmdt8NhlJpbOmi328=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FjEItjRkGw+RZ7NfHR2zX+cSiMZy9IfuODIOOzwcrmVOxAMtVYE+QXy961e8VylXa
	 AIScYiKoYo/uyjiAwEf1RIxI7/RAvB/2Pujo855ZuIDE69WIPZurkz8ixNV5/9Iy5o
	 NhFa1kIPNph737V2gEzx5/N/czZ075j+LudEs/i+vTkoWGwD62RL6KGWyIxi2d57Td
	 TvPvSanEVCIzmt9xgmqb3A+4cot8TOWyxUKQcZp5nlJaPZRoJcU6J5hDHv1gVdAGZa
	 5F8h6SGktfEUP8LCZc1T+yIcs3oEpd+CgPrqrQJClst9qmzouGxHODUSAddsedNS45
	 70+VnGNOMI8Kg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D2B160DBB;
	Tue, 15 Dec 2026 19:15:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 61A411BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 530E660DBB
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fanATkNui6ei for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:15:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E69A060DA2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=P92fgjm9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E69A060DA2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797362136; x=1828898136;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DMptpofoPipAOST0z5AaA9eTzHlmdt8NhlJpbOmi328=;
 b=P92fgjm9pCk5jl7yTETz7pPaRl1B9ZexN/xjyexgshOd0Lryczjx4S+f
 EVMCDacyp2RgfUE9o3wu/P5Q/o6PgnoBlyIK0eDK3INjtX62OQKjgcGbD
 5tUcoqmknmnbDYI/Fslr2tortpYfDwjvDDeQ4JcUOIoQoMD7uVHEeZKnv
 6nPvaSjbe/XQ9IU8HEka1w7A9znw36cfHrgvC8jyBPZ93OtZHCEiVRues
 gqduuDfFipN3hQA/fGNkUWyvPGDm0xEpN7j5wQA8SnwhE9Ie9TVRmAnU/
 3zINbz5F25h8HS4M9NOVSWQhzjSjyKbsUPcgxaGaOdKjbJk3zPSnfSnuU w==;
X-CSE-ConnectionGUID: uzCboCHUSf2YM6Azzi+qlA==
X-CSE-MsgGUID: ncG3x+bUSnmPa46Z4vA4Bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6445644"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6445644"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:15:35 -0800
X-CSE-ConnectionGUID: BZWYl0+QQlyQVActwEEFNQ==
X-CSE-MsgGUID: oGFI74cKTd+5FOxf13ToKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17319059"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 11:15:33 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id F2C2B32EB5;
 Tue, 15 Dec 2026 19:15:32 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Marcin Szycik <marcin.szycik@linux.intel.com>
Subject: [PATCH iwl-next v6 03/13] ice: fix NULL pointer dereference in
 ice_is_arfs_using_perfect_flow()
Date: Tue, 15 Dec 2026 20:15:19 +0100
Message-ID: <20261215191529.23032-4-marcin.szycik@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_is_arfs_using_perfect_flow() dereferences vsi->arfs_fltr_cntrs
without a NULL check. The pointer is NULL if ice_init_arfs() failed to
allocate it while ntuple is enabled, and ice_fdir_set_hw_fltr_rule()
reaches the dereference when an ntuple rule changes the input set of a
flow type that has no Flow Director filters.

Reproducer (needs CONFIG_FUNCTION_ERROR_INJECTION, CONFIG_FAILSLAB and
CONFIG_BPF_KPROBE_OVERRIDE):
  ethtool -K $PF ntuple off
  bpftrace --unsafe -c "ethtool -K $PF ntuple on" -e '
    kprobe:ice_init_arfs { @in[tid] = 1; }
    kprobe:__kmalloc_cache_noprof /@in[tid] && arg2 == 16/ { @arm[tid] = 1; }
    kprobe:should_failslab /@arm[tid]/ { @arm[tid] = 0; @in[tid] = 0; override(-12); }'
  ethtool -N $PF flow-type tcp4 dst-port 80 action 0

Minimized splat:
  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:ice_is_arfs_using_perfect_flow+0x39/0x80 [ice]
  Call Trace:
   ice_fdir_set_hw_fltr_rule+0x156/0x760 [ice]
   ? trace_hardirqs_on+0x18/0xf0
   ice_cfg_fdir_xtrct_seq+0x1ee/0x770 [ice]
   ice_add_ntuple_ethtool+0x105/0x410 [ice]
   ? ethtool_rxnfc_copy_from_user+0x59/0x80
   ethtool_set_rxnfc+0x10c/0x160

Return false if the counters are not allocated, as no aRFS filter can
exist then.

Discovered by AI code review agent.

Fixes: 28bf26724fdb ("ice: Implement aRFS")
Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
---
 drivers/net/ethernet/intel/ice/ice_arfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.c b/drivers/net/ethernet/intel/ice/ice_arfs.c
index 46f4b2940b41..2c7d211ab779 100644
--- a/drivers/net/ethernet/intel/ice/ice_arfs.c
+++ b/drivers/net/ethernet/intel/ice/ice_arfs.c
@@ -33,6 +33,8 @@ ice_is_arfs_using_perfect_flow(struct ice_hw *hw, enum ice_fltr_ptype flow_type)
 		return false;
 
 	arfs_fltr_cntrs = vsi->arfs_fltr_cntrs;
+	if (!arfs_fltr_cntrs)
+		return false;
 
 	/* active counters can be updated by multiple CPUs */
 	smp_mb__before_atomic();
-- 
2.56.1

