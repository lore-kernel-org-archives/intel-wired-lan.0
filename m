Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2A1606A33A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 12:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ClhlHRul;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LfTC9/LA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EC8DB408EA;
	Wed,  2 Dec 2026 12:50:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DXXU6ahzE4GC; Wed,  2 Dec 2026 12:50:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 105B5406BD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796215815;
	b=KHcIQ7yo+mYnu0IQEA73t3dqIBfXu3NsZA+KG8kJuRJ9VVgZU+/LTjkswY04zEpm9aXw
	 R7h/XrfTrMNBGIl6G6trKF6UIroIa1QOI5QYREhd1Iobt33VCfhEQmsm8FSk73sjT9KRM
	 tYNguBG5sjhoeoMVwRM2fLeVVuR1bWrydOuljs3+zetwrwqJdcOuBwATr30PaLsYOdeCC
	 PWm/8xCNLBfdTP3puYTD8VgfDOkhq3USkqPiBtD2f8YGgGYw6Z1rN39fVFSUEQxCyJvTO
	 nnc2NoBlXt2CvGzLHjCP5JSh3wXHTGzOKeacaI9o3re/R5dKvOMTTXmMWiBju7/YsZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796215815;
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
	bh=QTpl+0MaWJBBRjkXzOQctFxtZ/ZZm3GTC/N7ZALJIsY=;
	b=WnVAXwkMMWbCr+x5f9ilqQ7tT9ZDKggbXAQVggemnDfgQTOjjiPDHMFpW645toitjTfy
	 gknW9iwqdzw+VIk4hfWP2qUY+9CfKQyINJNznmQ5Gmd2oB9JwoNrtoTCfbGKrSz9vkMDs
	 E/5pRbQBCnm8oZzDKl7sU0ksUTu0ygivEGA6aguZ77U3LtVPIZ3rRFKvDY23UzEpKrUJO
	 Ch5FRXSMy5ULu4CcLe2yNouxEW4q/Ucss7poRUnTCQqP33bU8ZQi/SwJa/F514Z0NGlhs
	 +tl1b+Oo6DIdwW353kbsOqSSIKc3Q9gC8+x/Z6+XhbYPVgqmjAvdiwi0gA2IvzJ7HTA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796215815;
	bh=QTpl+0MaWJBBRjkXzOQctFxtZ/ZZm3GTC/N7ZALJIsY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ClhlHRulYz7dg2a2rSrhpSU3yDJI0jWKxw+rwEkcX9GjslNvP+WMWTPQmxd91PT1D
	 Cg7DpeMVmNLZtXVel5dgCs6WF0A/OoLRrYAWI9B89PRnb9cJHQDOIsBfsvsiiARFz1
	 bs0k7ahpYyIrCNrtH7xXhlogXlEskYfLBfWvCfG4EwgAawVWcZvJ5+ydNIPmzXnDnJ
	 lm4nqh08qijph6EIVIYLHgJioJPfYEQhzqvg1Rcf0g79IzDZnfpS5R9452EzGWCZqK
	 7OEyo9Bx58Yux8Vc/XdKx6ZKCXu558dHdZ1P2g2p8BbndlPuNmW+ezrZk01h8U+1W/
	 vSSRFMm0F7edA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 105B5406BD;
	Wed,  2 Dec 2026 12:50:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6FFCE3C0
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 628E7606C2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1K26iXLYWRkg for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 12:50:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 75FCA6078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=przemyslaw.kitszel@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=LfTC9/LA
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 75FCA6078F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796215812; x=1827751812;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=QTpl+0MaWJBBRjkXzOQctFxtZ/ZZm3GTC/N7ZALJIsY=;
 b=LfTC9/LAUwBKPY2P0jGJgO+f5r1ALAWEmmhKZjjXRBcuzYZoFki+/7uk
 2CIPx8SYRJS+QWBaVdU7oDdS3ifuU0F9bteyVrW+Jdhvt5Qz2cp7lQz0o
 naEog3oarvk24RXYatiDMgF83ejQcqesSrY0i8p9R3+D1Pa9qvGWW9vxZ
 D3Tt6KvgqFQgrFXcqN8B43vy4DngIDD+CgHt14IDaxHv0VlXrcG4eG+/Z
 rps51OK9lZvuTw3WJBoinnI0MEVl2XsIfAbDJaOtRjPuioJxa8fz5526z
 DXSqil4kLnAEXqMe3sfRFDbNX7i94xosASMQtubvwIssf9RhA9C+nykTp g==;
X-CSE-ConnectionGUID: 5O1s1IoyR8SyAPsKmEQYTg==
X-CSE-MsgGUID: sPkG0tPnQhGnhgm1habnbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5052222"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5052222"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:50:11 -0800
X-CSE-ConnectionGUID: ZRJ2r7N4SN+0h1MFNeKZ0Q==
X-CSE-MsgGUID: IE4IqbXtSnuZnfxh7OxZpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15168160"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa012.fm.intel.com with ESMTP; 02 Dec 2026 04:50:06 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.245.159])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 506B62FC53;
 Wed,  2 Dec 2026 12:50:04 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com,
 donald.hunter@gmail.com, jiri@resnulli.us
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 horms@kernel.org, andrew+netdev@lunn.ch, Petr Oros <poros@redhat.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH net 2/3] ice: lock VF config while changing its MSI-X vector
 count
Date: Wed,  2 Dec 2026 13:48:02 +0100
Message-ID: <20261202124956.18277-3-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_sriov_set_msix_vec_count() rebuilds the VF VSI and rewrites the VF
queue and interrupt mappings without vf->cfg_lock. The PCI core only
makes sure that no driver is bound to the VF, the PF can still reset the
VF at the same time, e.g. from ndo_set_vf_mac() or ndo_set_vf_vlan().
Such a reset rebuilds the same VSI under vf->cfg_lock, and one rebuild
frees the VSI arrays that the other one still uses. Reproducer, with one
VF that has no driver bound:

  while :; do
          ip link set $PF vf 0 mac 02:00:00:00:02:01
          ip link set $PF vf 0 mac 02:00:00:00:02:02
  done &
  while :; do
          echo 33 > /sys/bus/pci/devices/$VF/sriov_vf_msix_count
          echo 17 > /sys/bus/pci/devices/$VF/sriov_vf_msix_count
  done

The first MAC change already oopses, with RTNL held:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:ice_free_q_vector+0x16/0x140 [ice]
  Call Trace:
   ice_vsi_free_q_vectors+0x20/0x40 [ice]
   ice_vsi_decfg+0x59/0xc0 [ice]
   ice_reset_vf+0x38f/0x5a0 [ice]
   __ice_set_vf_mac+0x10a/0x160 [ice]
   do_setvfinfo+0x5d/0x450
   do_setlink.constprop.0+0x57f/0xd20
   rtnl_newlink+0x4a4/0x9b0

Take vf->cfg_lock for the whole change, like the other paths that
reconfigure a VF do. It nests in the device locks of the PF and the VF,
which the PCI core holds here; the reset paths take vf->cfg_lock without
any device lock.

Fixes: 05c16687e0cc ("ice: set MSI-X vector count on VF")
Reported-by: Petr Oros <poros@redhat.com>
Closes: https://lore.kernel.org/netdev/20261126094321.40071-1-poros@redhat.com
Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_sriov.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_sriov.c b/drivers/net/ethernet/intel/ice/ice_sriov.c
index c49f48b5ae38..5916cf7bf914 100644
--- a/drivers/net/ethernet/intel/ice/ice_sriov.c
+++ b/drivers/net/ethernet/intel/ice/ice_sriov.c
@@ -957,14 +957,18 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 	if (!vf)
 		return -ENOENT;
 
+	mutex_lock(&vf->cfg_lock);
+
 	vsi = ice_get_vf_vsi(vf);
 	if (!vsi) {
+		mutex_unlock(&vf->cfg_lock);
 		ice_put_vf(vf);
 		return -ENOENT;
 	}
 
 	/* No need to rebuild if we're setting to the same value */
 	if (msix_vec_count == vf->num_msix) {
+		mutex_unlock(&vf->cfg_lock);
 		ice_put_vf(vf);
 		return 0;
 	}
@@ -998,6 +1002,7 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 		 vf->vf_id, vf->num_msix, vf->num_vf_qs);
 
 	ice_ena_vf_mappings(vf);
+	mutex_unlock(&vf->cfg_lock);
 	ice_put_vf(vf);
 
 	return 0;
@@ -1012,6 +1017,7 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 
 	vf->first_vector_idx = ice_virt_get_irqs(pf, vf->num_msix);
 	if (vf->first_vector_idx < 0) {
+		mutex_unlock(&vf->cfg_lock);
 		ice_put_vf(vf);
 		return -EINVAL;
 	}
@@ -1024,6 +1030,7 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 	}
 
 	ice_ena_vf_mappings(vf);
+	mutex_unlock(&vf->cfg_lock);
 	ice_put_vf(vf);
 
 	return -EINVAL;
-- 
2.51.1

