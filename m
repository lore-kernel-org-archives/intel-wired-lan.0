Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0E8606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 10:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=elN+Iub0;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eT4AzJG8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A973E80CA3;
	Mon, 14 Dec 2026 10:22:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 12ftF9UQlKE4; Mon, 14 Dec 2026 10:22:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1424480CED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797243750;
	b=FvsXTWxyHBrbsJzaT9y8cr9vHAvYnic2nPZQUrWfmX83EA6HPU9t/sDmlBfcxFL7RxOi
	 pKGYjfD9jFsh55SXTmbkVyV27XyOe8dkTdGQgPGPZQ8cpftldOSPu4V45zKGQ4UsOmsK7
	 mlyENhHM7wWx93UdhqahjOAsUgkO8z/VWSgh4GLSaLgo0Z06dE8KvC2otLVB+i0W31clC
	 ot0S9S8l2IFvCrX/C0w8JyLYOnZYamDusgGiD8WJq52cJyGzPIUUIxKJbpyIRsmXcD4Mz
	 75XBAErP/VAnKuNetvu6k5kHK9t5rFn16YuxDMT8aIeXZ4bF26AKOVFaa25cmFiCvgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797243750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5gwyfAvICARIn1G4zlIj+tN1YxqPZByrR0VFdP16MeE=;
	b=e2BywN8sfQmfy7cPJnGaBFaRZuVgvXudRUiIuhOZFiD8zBJ245mzjLh2uU/ovE+mCOb1
	 eialw119/mYuUKIiuzz2pPAhu4cG3InzhZ+n32i4c7/6RmW4Yzs7xm+v91L6rxGmF9jeG
	 WJ58IE/Ge0MBsGGbKrVEDGf44y6YAcliLHYATC/htM/t4jXs89LJxn42YAUeVEou2OlML
	 t13n1jyCz3aC1o6Zw5PnTc0P+Tmh5SoR1ZXZu53etVL9cGje85o8+2hVlVV7tZCbAq4zB
	 jr17rih3RZAwOPDdqGzoOAeyfVLGO4Ofpqr21eDXqnKKbyjvtEunB9RGrkA+AVeaHrw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eT4AzJG8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797243750;
	bh=5gwyfAvICARIn1G4zlIj+tN1YxqPZByrR0VFdP16MeE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=elN+Iub0teKg9DAONwJ5jtyUv5GBpJTIUlg8w+PvIfKyEs00YaG2gr5dAMmWGKS5e
	 Aez5Q166NxEhdeGGst1zCAhujSe8RBdz/qAq9jZBgfE25cFEV3bj8kejySUqYXVYEM
	 6vqCkLTsFIlapUnMu/bvGUBFmF8kDCjhdYU0vlyxblxkby3fKLrD2jix+2D8KyYx/v
	 9PM4Zq0m+GzmeuV3B7piGpNK7tIBwgduS4iuQJeUxwXymDoz47sfFHIFTQksz5DAbo
	 L3v3rd2Sw3P2B/TxmXOvGB7ZJCgskGjx7a3fH8Q10q009fZdpOGBDU3/848t1DESG+
	 MVgiSiOP0I1Rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1424480CED;
	Mon, 14 Dec 2026 10:22:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B71B1D3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 10:22:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9D5F980CED
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 10:22:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yMo35EU6rK5J for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 10:22:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8614C80CA3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=192.198.163.9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.9;
 helo=mgamail.intel.com; envelope-from=michal.swiatkowski@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=eT4AzJG8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8614C80CA3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 10:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797243748; x=1828779748;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=5gwyfAvICARIn1G4zlIj+tN1YxqPZByrR0VFdP16MeE=;
 b=eT4AzJG8gwByz7tt5el8ZVcYkIHCaOkhVnQTRMh1xtQPwXSnuhQsjT7R
 N9B/wc34D02TnulQi5MQsfucoN4u3DgsMGrlYsZHJMNOOMDtBmtlrtNAj
 0zpaCjKWcvWGR/IWVyW24SaqVmkiI8xheYSG2aVi2RJwza/76c2XcDSWr
 Dq8idBV8S8xDzrzk2tLYjJNCWL1SH5vJ+ihSfnk8Y3H9OaA4wC9e7WrRR
 GyvFTHIwmx2uUiPKoH3l2cGtZakuH5JZyq7DU4zEZU1NGhQM8PCqDwyHH
 3s48EYPUo9e/iMzHYcLiLoXGjDCT/JOEh3HETXIhSn4AKKFyaSR2XoDc9 A==;
X-CSE-ConnectionGUID: u5MP+1MsT06b+v28zV9jkg==
X-CSE-MsgGUID: Eh0oqkPyQvua5V2um0SSgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6141141"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6141141"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:22:26 -0800
X-CSE-ConnectionGUID: POQC/uJ6Ri+uIT+m49+WVw==
X-CSE-MsgGUID: opnlxJrcS4K/3hBYpUSS0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18243708"
Received: from os-delivery.igk.intel.com ([10.102.21.165])
 by fmviesa012.fm.intel.com with ESMTP; 14 Dec 2026 02:22:25 -0800
From: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
Subject: [PATCH iwl-next v1] ice: do not wait for reset when reading VF stats
Date: Mon, 14 Dec 2026 11:22:17 +0100
Message-ID: <20261214102217.971469-1-michal.swiatkowski@linux.intel.com>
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For a VF, ops.ready() waits for the VF reset to finish. When VFs are
created in switchdev mode, a port representor is created for each of
them and registered with register_netdev().

register_netdev() reads the netdev stats, but at this point the VF is
not initialized yet. ops.ready() then always waits for the whole reset
timeout (~850 ms), so creating many VFs takes a long time (64 VFs: ~56 s
instead of ~1 s in legacy mode). A "VF ID: %u in reset. Try again."
message also appears in dmesg for every VF.

Reading stats does not need to wait for a reset to complete. The stats
can be safely read whenever the VF is not disabled.

Add a new ops.disabled() for this case. For an SF reuse the existing
ice_repr_ready_sf(), as it does not wait for anything.

Fixes: 54f077123952 ("ice: implement netdevice ops for SF representor")
Signed-off-by: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
---
 drivers/net/ethernet/intel/ice/ice_repr.c | 9 ++++++++-
 drivers/net/ethernet/intel/ice/ice_repr.h | 1 +
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_repr.c b/drivers/net/ethernet/intel/ice/ice_repr.c
index 4181b9409ab9..6744cba0e5ad 100644
--- a/drivers/net/ethernet/intel/ice/ice_repr.c
+++ b/drivers/net/ethernet/intel/ice/ice_repr.c
@@ -64,7 +64,7 @@ ice_repr_get_stats64(struct net_device *netdev, struct rtnl_link_stats64 *stats)
 	struct ice_eth_stats *eth_stats;
 	struct ice_vsi *vsi;
 
-	if (repr->ops.ready(repr))
+	if (repr->ops.disabled(repr))
 		return;
 	vsi = repr->src_vsi;
 
@@ -320,6 +320,11 @@ static int ice_repr_ready_vf(struct ice_repr *repr)
 	return ice_check_vf_ready_for_cfg(repr->vf);
 }
 
+static int ice_repr_disabled_vf(struct ice_repr *repr)
+{
+	return ice_is_vf_disabled(repr->vf);
+}
+
 static int ice_repr_ready_sf(struct ice_repr *repr)
 {
 	return !repr->sf->active;
@@ -470,6 +475,7 @@ struct ice_repr *ice_repr_create_vf(struct ice_vf *vf)
 	repr->ops.add = ice_repr_add_vf;
 	repr->ops.rem = ice_repr_rem_vf;
 	repr->ops.ready = ice_repr_ready_vf;
+	repr->ops.disabled = ice_repr_disabled_vf;
 
 	ether_addr_copy(repr->parent_mac, vf->hw_lan_addr);
 
@@ -519,6 +525,7 @@ struct ice_repr *ice_repr_create_sf(struct ice_dynamic_port *sf)
 	repr->ops.add = ice_repr_add_sf;
 	repr->ops.rem = ice_repr_rem_sf;
 	repr->ops.ready = ice_repr_ready_sf;
+	repr->ops.disabled = ice_repr_ready_sf;
 
 	ether_addr_copy(repr->parent_mac, sf->hw_addr);
 
diff --git a/drivers/net/ethernet/intel/ice/ice_repr.h b/drivers/net/ethernet/intel/ice/ice_repr.h
index 35bd93165e1e..712924888aaa 100644
--- a/drivers/net/ethernet/intel/ice/ice_repr.h
+++ b/drivers/net/ethernet/intel/ice/ice_repr.h
@@ -37,6 +37,7 @@ struct ice_repr {
 		int (*add)(struct ice_repr *repr);
 		void (*rem)(struct ice_repr *repr);
 		int (*ready)(struct ice_repr *repr);
+		int (*disabled)(struct ice_repr *repr);
 	} ops;
 };
 
-- 
2.49.0

