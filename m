Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1CD2606A332
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=c1BQQH7S;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aV8iCh4c
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 98F5D82305;
	Fri, 18 Dec 2026 14:00:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b2K-zEkZygXz; Fri, 18 Dec 2026 14:00:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5C99082309
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602414;
	b=bLj8AZOTigzbEOwiLoHDX0jwaKOpwt13J9+ud6f7c+d67ICC37Sh1+TUM6LvPNn45vkX
	 yFloh++v+T1fCDwboZwtdpsixfoS2HQt6LQGpU6GuvRp+sTNBGXWb62RF8hFNiV5OkOEK
	 52qWk6ouUA9IzSovnoJdojbITjlieym8tGaKDkYp0GpZfQdhOJGvswKBP1xYe31jNnpwQ
	 oKQkVSoXcGKgMiRrjDHqoDKRfQoL9HG0GKYJsHyEGjeWsOrAvnMoijCjQpmfE2Fes+XEy
	 cSG2KKPo+P8DXK7kE4vIQB6YYiNmPUSqxBLLEK07mRmLg7ASyKa4Pm+KaO9vkwVoTGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602414;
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
	b=XZiZjkVkd56ReaEptYZ26edOgshjsSXiOyw4E2Oqpv/45AOzr4aDin2b90s3oiS+QHOX
	 dGJTYhsAZSqVolVmNFq9r5gvW3lbIhT2WYsqlA3o58bhOZO3ICArMfzVBoORuh6dj0srM
	 8MoeOsb9VleN9X0c8oWJsKksXaAPzQRey4/SYH+qB90Y+GQBaJZRKJfHc6e8D+a2swwTd
	 oQlaBstC+LvYt5z4qrus7jYn8PeQfkBNvdKsWMBVVwKlw7ljm/keyQLtzvpYRuHY3wNk4
	 Yvqhu4edcSrQe5Hni6VZvxSokEki4cfcLcAyL+x/d9g4W9ymVT31kI4BV4YqLT1u5UQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797602414;
	bh=DMptpofoPipAOST0z5AaA9eTzHlmdt8NhlJpbOmi328=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c1BQQH7SRqSUPfxzvQKuqvNMm8nmRN3YgUHwpCwyXadDZOpqzKLnt/C32HrNQ9G0J
	 w7Z/BGFw916XgMq88uWiV9MtTweYVTgt0ZytKb1jIHghAS58mHEUGPwDXx2FSE5QkS
	 NQxnau6X4HXp+07u96LnVkP9+7Owx/ikYlkx7TF9YuVx6Z/wvQZabwrkTk5PCoUXwi
	 spb7iDk4HcaodUvksREMvDs3dVF/y0bE037avrtJt3MYwXXtfH29/Y8TrUgfrfdjUp
	 5FodcVaiv7KMYEtmp2j+WwaAnzldZ2t7LG72cPUVXaT1TGYtfpStW5NTXeM7nNUnts
	 lvrLYjMrrji7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C99082309;
	Fri, 18 Dec 2026 14:00:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CCEFD475
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CAA6E60884
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7N93n36PTk-G for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:00:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B3B25606FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=aV8iCh4c
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B3B25606FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602412; x=1829138412;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DMptpofoPipAOST0z5AaA9eTzHlmdt8NhlJpbOmi328=;
 b=aV8iCh4crVEBlnYJLCBD8K502uajr4OX7mgCfTvI8isdcFxz/RXrlzLK
 8reMpsBYEAVfOiL+WV2ypM4PYq5Wd3JkQSQb5rhHBsNqlsMgWy93X4L8g
 DJLWu5MQA/Edw4l0NmSauFyQgYaep/jFaD9FDTFl+dN5F/UCQVDaA4Pgo
 PHflCwOzDLYg0tc8e1HMQ3f4HkKVyj7w/Hq4Q6AN6yViscfQzWrUQQ3Ey
 PL923DOFEhHDeuGHaC2FVQE7y5jRGiE4cEQJaAS6xCJRd78nVfEabRy1a
 aefj4KTbZryXG6NeHL4cDbyy4ntCl5EaSDvCse24nX6BQGJpxhCHshhWw Q==;
X-CSE-ConnectionGUID: c3yS45QBQ7ufu2I13IeeVQ==
X-CSE-MsgGUID: GqFXkRO5QBaZnqowAbvnVg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6680403"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6680403"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:00:10 -0800
X-CSE-ConnectionGUID: 12GN7ErHSAOVTIT8EPcsnw==
X-CSE-MsgGUID: JAfozSGHQFCSSJmRgCI2jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18509937"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 06:00:09 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 401272FC68;
 Fri, 18 Dec 2026 14:00:07 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Marcin Szycik <marcin.szycik@linux.intel.com>
Subject: [PATCH iwl-next v7 03/13] ice: fix NULL pointer dereference in
 ice_is_arfs_using_perfect_flow()
Date: Fri, 18 Dec 2026 15:00:10 +0100
Message-ID: <20261218140021.20529-4-marcin.szycik@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

