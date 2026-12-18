Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C58606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=U1q6ZAvW;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cPQ/eRi9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 742398232F;
	Fri, 18 Dec 2026 14:00:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kO7lz5Eqix3x; Fri, 18 Dec 2026 14:00:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0086D8232A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602423;
	b=s8R7ULQyeXCGEXd2BFePlPkjTWSH4ENhPbMRs/sG5KCx6skgwqwZSVw977dQrFuZDbdI
	 y/N2CshPXfbbZXU18rMm1Tj/yMdR90rXT3tJXRTuWqvo6IEH1ot/DnDEYzKn4KDRQ68fP
	 fI3XSCe6vqLRP1jFrUoMabHm99b/cP/9ZMlbfrXGFrzTBIYsM0ooo29gYmzHljwL9jPoD
	 rRBwbzhvmsGqIrMr6R454LqrGIon6EubTiAXAxCsh/Ar20SGMxl3WnxUUfu5cQ7uJ+wMi
	 tK6L+NdV5/3g18/4QIuARYlzOvGgGghNPLEyvoY3NBuA0Hl7khynBM6E0Vl7yr/pevA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602423;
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
	bh=CdGBRZTSL8yMtEnXViqPK5RBnVaWZbPLZtEWJuxT03U=;
	b=mm3Hc5b9O5ZMiEvlJFWko52Mom3q5SAgqQrg3XA8yLVV0kIrimOYF1JXkpwPB/TLkUh/
	 CtFM2WZsap4vOYZytxDIiGZOuNw9aY7rpJ/TT3K6yTzOk18tdq4lch69dyiU/5eWMntRU
	 lAxCi2CdHXWS/lPP1lSvEwPv4XN8HJTOv7sxLCJtOVZCBfQkZC/ZBUKpPExtJT75IVqRv
	 mhtiAK7IqW7Ox2guyG/ieqWQC18GaO60R4JZ9S4+KZAhTr6NHycR1xdjYU+/LjwoYHo7H
	 AvG49tNzkcJDlYtfRy6Xl8whY2XTvTOV9JqYsK4XHhQc+g3jIWQLxwBP4HxlbpBntTg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797602423;
	bh=CdGBRZTSL8yMtEnXViqPK5RBnVaWZbPLZtEWJuxT03U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=U1q6ZAvWbNmwSsh31qIkQ6QyB8U7N2dpSTD3auT6HjpuLbtnw51SJib8I4jpC/axa
	 rm+/ZXBxJtX0lC5ID22KWohEFagxyyB72yACN5FSx5yHizbP/as7U44nhwhbe0aLlQ
	 5L+chGPWMEBi89wxhECtFZ04ddAIOxxjbpaEQcGUBtg0JobCkug+VyxgXivE610p1c
	 0E/vr2pg7NrDuGStpMG26boMhiGqfVXgbAnsCY+1vKbYTW2yNl81dN3Uy2FqhRtMce
	 Z/eT43s9T4qVTBMHAfRjBNHQE9M5SevyiOFE1aD+HUmVPNb+rwuF7tVwK6qC6eVzZ4
	 Ma4cT0Yh1RewA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0086D8232A;
	Fri, 18 Dec 2026 14:00:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C7CF475
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 439E060833
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6hs_9WAuYGVV for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:00:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 667F3606FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=cPQ/eRi9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 667F3606FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602417; x=1829138417;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=CdGBRZTSL8yMtEnXViqPK5RBnVaWZbPLZtEWJuxT03U=;
 b=cPQ/eRi9aNLep70LuniglFNzmbLdL63XYVyHBiuo1my/Owbg0MMLPcad
 532nfqRsJO/gNFegoFenu83y5qYB4cni7S6daD+R3Of/emeZ+l8fT7iRn
 2UgugWeK1vhkagAC0DPRqkftGvwzXO6h3z8ch8xGZ/vuliaWh8s1V+lxJ
 6B36211TcVCU28j2Gu+ptoUkJwQUwTEzIFjhTnIXBNDpFN9MW0j0AYkIh
 e/6zLLNh9cxOYhocLq+loJsDn/3eA580UMipbVteQHnMfZVsoha4akq+o
 MmWWrlwa0FM2jEAuSWrhNgkJu1Yv4dcf5jxPwCXX17J5a5ohvsiP965o4 Q==;
X-CSE-ConnectionGUID: ETuhfHmBRpWjSCAMOULCLw==
X-CSE-MsgGUID: U1na2tKHTvekQLcqmQPMwg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6680420"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6680420"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:00:16 -0800
X-CSE-ConnectionGUID: c1xHkoiCSXK4i9utIQQ/aA==
X-CSE-MsgGUID: klFi8hpRRt+pFqXmD9D09g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18510001"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 06:00:14 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id EAF38312C5;
 Fri, 18 Dec 2026 14:00:12 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Marcin Szycik <marcin.szycik@linux.intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Rinitha S <sx.rinitha@intel.com>
Subject: [PATCH iwl-next v7 12/13] ice: re-introduce ice_dealloc_flow_entry()
 helper
Date: Fri, 18 Dec 2026 15:00:19 +0100
Message-ID: <20261218140021.20529-13-marcin.szycik@linux.intel.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_flow_rem_entry_sync(), ice_flow_acl_add_scen_entry_sync(),
ice_flow_add_entry() and ice_flow_free_prof_entries() each open-code
the same three-call free sequence for struct ice_flow_entry.
Re-introduce ice_dealloc_flow_entry(), which was removed in commit
ad667d626825 ("ice: remove null checks before devm_kfree() calls"), to
deduplicate them.

Unlike the removed helper, which freed entry->entry and the entry
itself via devm_kfree(), the re-introduced one frees entry->entry and
acts via kfree(), matching how they are now allocated. This is a pure
refactor with no functional change.

The helper only frees the entry's own SW-side allocations. It does
not touch the flow profile or scenario the entry was part of;
callers remain responsible for unlinking the entry from those first.

Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Tested-by: Rinitha S <sx.rinitha@intel.com> (A Contingent worker at Intel)
---
 drivers/net/ethernet/intel/ice/ice_flow.c | 40 ++++++++++++++---------
 1 file changed, 25 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethernet/intel/ice/ice_flow.c
index 715d05c004c2..1fb872e5451a 100644
--- a/drivers/net/ethernet/intel/ice/ice_flow.c
+++ b/drivers/net/ethernet/intel/ice/ice_flow.c
@@ -1520,6 +1520,26 @@ ice_flow_find_prof_id(struct ice_hw *hw, enum ice_block blk, u64 prof_id)
 	return NULL;
 }
 
+/**
+ * ice_dealloc_flow_entry - Deallocate flow entry memory
+ * @hw: pointer to the HW struct
+ * @entry: flow entry to be removed
+ *
+ * Frees @entry's own SW-side allocations and @entry itself. Does not
+ * touch the flow profile or scenario @entry was part of; callers are
+ * responsible for unlinking @entry from those first.
+ */
+static void
+ice_dealloc_flow_entry(struct ice_hw *hw, struct ice_flow_entry *entry)
+{
+	if (!entry)
+		return;
+
+	kfree(entry->entry);
+	kfree(entry->acts);
+	devm_kfree(ice_hw_to_dev(hw), entry);
+}
+
 /**
  * ice_flow_get_hw_prof - return the HW profile for a specific profile ID handle
  * @hw: pointer to the HW struct
@@ -1754,10 +1774,7 @@ static int ice_flow_rem_entry_sync(struct ice_hw *hw, enum ice_block blk,
 	}
 
 	list_del(&entry->l_entry);
-
-	kfree(entry->entry);
-	kfree(entry->acts);
-	devm_kfree(ice_hw_to_dev(hw), entry);
+	ice_dealloc_flow_entry(hw, entry);
 
 	return 0;
 }
@@ -2759,9 +2776,7 @@ static int ice_flow_acl_add_scen_entry_sync(struct ice_hw *hw,
 		 * handle remains valid for deletion.
 		 */
 		exist->id = e->id;
-		kfree(e->entry);
-		kfree(e->acts);
-		devm_kfree(ice_hw_to_dev(hw), e);
+		ice_dealloc_flow_entry(hw, e);
 		*entry = exist;
 	}
 out:
@@ -2894,11 +2909,8 @@ int ice_flow_add_entry(struct ice_hw *hw, enum ice_block blk, u64 prof_id,
 out_unlock:
 	mutex_unlock(&hw->fl_profs_locks[blk]);
 
-	if (status && e) {
-		kfree(e->entry);
-		kfree(e->acts);
-		devm_kfree(ice_hw_to_dev(hw), e);
-	}
+	if (status && e)
+		ice_dealloc_flow_entry(hw, e);
 
 	return status;
 }
@@ -3012,9 +3024,7 @@ void ice_flow_free_prof_entries(struct ice_hw *hw, struct ice_flow_prof *prof)
 	mutex_lock(&prof->entries_lock);
 	list_for_each_entry_safe(e, t, &prof->entries, l_entry) {
 		list_del(&e->l_entry);
-		kfree(e->entry);
-		kfree(e->acts);
-		devm_kfree(ice_hw_to_dev(hw), e);
+		ice_dealloc_flow_entry(hw, e);
 	}
 	mutex_unlock(&prof->entries_lock);
 }
-- 
2.56.1

