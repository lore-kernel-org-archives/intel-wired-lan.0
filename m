Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B17606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=A7Wde7wl;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nyB9A8P+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A85060DA3;
	Tue, 15 Dec 2026 19:15:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a_mSlWVqQR5O; Tue, 15 Dec 2026 19:15:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AC22960DBF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797362141;
	b=UrYFVB/nI0dv7oL91/hNGF8b/Ltu5URGvj6eJgN9AeNpDBIPksl2ZtebJLENuA27RuuN
	 700vQYDaZm2AD3Ij2wiW79W1auowczPwHE6DeY1yvKtJAA+RSXHi706ZSAtZEgM0aqHae
	 nN4x4ENOhRUufAQu0QEeEXmF0WZnE+D4nrzGq09jv8oP45/qH9+0MsTdx4i0af494QMkW
	 m5oyAn92yfvt3nB9wwOI37+vAXaV0jqW9YJlBOUdWoskM4HBT8Egt9U5df8FlE8n9iuki
	 BSJiMrbpY3zxffkka2CgMXB1Qt7zaGwYBbSDroQtMlmch9rAiHvq7SVP8yocM56RU2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362141;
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
	bh=O+WtVccuInTGxWExfn0BJ99uhVsJJVjs/TLaGlAo/uY=;
	b=R9n8jcZJCihBVHx1z/D6Nrpnps81OSFDcrQrZXsKC5wgXWx+i+CsdabhBgLLEHJEe8Dm
	 gvDcMcRJWo2jPt+oktC9ZCNz67AJY4Ek4rX+IsIa0wBMjx4+FAQQo2X+KwV7I8ANPSVvw
	 dSTB5S5j4r0H6hwFK6DuKoImUdHzPlhZX91kW+X0cmpp3NFmKtyGfmPXfXP6LdSLgEQrU
	 VOsV1FKCwtFD29PzJQZ0ODESb/uXrSAargYvlOHh+31JCvTcAkB4LKduVmIG1vYRFCKi5
	 gvjapkRjFIPSS5CwO0EXcdkqFshDxsbWe6pRrGX7vGKN6X2jpeI4Ev9cIeujn3MijAw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797362141;
	bh=O+WtVccuInTGxWExfn0BJ99uhVsJJVjs/TLaGlAo/uY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A7Wde7wldPVhM4D1ThwXv/1tnVg+R0vmOOj1VcwUwWznh70KHeGVUE8CUA5s8nQWY
	 N+I7atz1KQ8AK950dMhBL6TFzngSXk80o1MkSsXpxyrzXaLmL3a8Xm3MRgztaONafb
	 6F32OGyaKEAnlQBH+zLPf30Kt4JxalOnlviGiWWLSDQYCvVgYrpqJeL0v6tmhpVxXk
	 Kfh/qCuC2dad4ndLjn5uMuo/Vy6lm01h2mB4FJ/avmDwBqf4aQh1lJ7ARIRT/saZ/8
	 5knKNj73TyP8hSe3AhLK7xkQ4NFN5wk4cY9FxDAkHhvdHhq/JZI+f6g4/SPcv9qnoz
	 or4Yqst4CkXZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC22960DBF;
	Tue, 15 Dec 2026 19:15:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D55A0762
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BB00840B5C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ddWk9oZFh8fF for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:15:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7261340652
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=nyB9A8P+
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7261340652
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797362138; x=1828898138;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=O+WtVccuInTGxWExfn0BJ99uhVsJJVjs/TLaGlAo/uY=;
 b=nyB9A8P+hRHwjr78VIohSbUHLWSgyy/1ruRflh+P6cKFGOUbV3blNA2B
 1LO1T3QIg925kk4B3rpxe6xqpJnFQA0UnSPT6OnMfYB73VvLT7aVRdXYf
 Ouhxt3/rMDiiDQ3/TQum7HNEl7ra3P2PzMBUAZ07iUsKtj0V/XwiXdWee
 jVeUqqGj2713+fjtb4VO4Qrc5JDo78Fs5zigVBa2tG6IUnBJs/FpHkVuM
 Y/zqZqIiBwavvvPImFyHCIBOIHkSwHdibGLMX5Cv/JNMZVWtHD8hqdLU5
 nUAlca2bpdsmV6SkGtqIi6AjgbZeATKWcgyhbYTY9pNcAYvKxc7q4av+l A==;
X-CSE-ConnectionGUID: FbPhf2weRHq4oF6OLkZnAQ==
X-CSE-MsgGUID: ETE0AU9sTaazWeU52VMwXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6445646"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6445646"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:15:35 -0800
X-CSE-ConnectionGUID: ABLkPzHrQKO+hD7B80T2/w==
X-CSE-MsgGUID: Suj7xg3AQ9iQIAACFksbZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17319062"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 11:15:33 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 8C48532EB4;
 Tue, 15 Dec 2026 19:15:32 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Lukasz Czapnik <lukasz.czapnik@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>
Subject: [PATCH iwl-next v6 02/13] ice: fix stale FDir profile after replacing
 a filter with another flow type
Date: Tue, 15 Dec 2026 20:15:18 +0100
Message-ID: <20261215191529.23032-3-marcin.szycik@linux.intel.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lukasz Czapnik <lukasz.czapnik@intel.com>

When a Flow Director filter replaces the last Flow Director filter of a
different flow type at the same location, the old flow type's profile is
not released, as ice_ntuple_update_list_entry() only does so on delete.
For tcp4/udp4/tcp6/udp6, the stale profile keeps aRFS blocked for that
flow type even after all ntuple rules of that type are gone, because the
default perfect-match profile aRFS needs is never restored.

Reproducer:
  CPU=3
  ethtool -K $PF ntuple on
  echo 32768 > /proc/sys/net/core/rps_sock_flow_entries
  for q in /sys/class/net/$PF/queues/rx-*/rps_flow_cnt; do
    echo 2048 > $q
  done
  systemctl stop irqbalance
  grep -E "ice-$PF-TxRx-[0-9]+$" /proc/interrupts | while read irq rest; do
    q=${rest##*-}; echo $q > /proc/irq/${irq%:}/smp_affinity_list
  done
  ethtool -N $PF flow-type tcp4 dst-port 5001 action 1 loc 1
  ethtool -N $PF flow-type udp4 dst-port 5001 action 1 loc 1
  ethtool -N $PF delete 1
  taskset -c $CPU iperf3 -s -1 -D
  # iperf3 -c $IP # on link partner
  # Rx should land on queue $CPU

Note that if the bug manifests, the TCP stream might still incidentally
get steered to the same queue.

As no ntuple rules are left, aRFS should steer the flow to Rx queue
$CPU, whose interrupt is served by CPU $CPU where the receiver runs, so
rx_queue_${CPU}_packets should account for the traffic. Without fix,
ice_rx_flow_steer() returns -EOPNOTSUPP for every TCP/IPv4 flow and the
traffic stays on whichever queue RSS picks, so packet processing and the
receiving application run on different CPUs. Toggling ntuple, reloading
the driver, or adding and deleting another tcp4 rule brings aRFS back.
Connectivity is not affected, only Rx locality.

Release the old profile whenever no filter of the old flow type is
left, unless the replacing filter has the same flow type and thus uses
the already programmed profile.

Discovered by AI code review agent.

Fixes: cac2a27cd9ab ("ice: Support IPv4 Flow Director filters")
Signed-off-by: Lukasz Czapnik <lukasz.czapnik@intel.com>
Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
index d90d9f53f39a..1f742ad96c36 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
@@ -1725,7 +1725,12 @@ ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
 		ice_ntuple_update_cntrs(hw, old_fltr->flow_type, false);
 		/* update sb-filters count, specific to ring->channel */
 		ice_update_per_q_fltr(vsi, old_fltr->orig_q_index, false);
-		if (!input && !hw->fdir_fltr_cnt[old_fltr->flow_type])
+		/* When a filter is replaced by another filter of the same flow
+		 * type, the new filter's profile is already programmed and
+		 * must be kept.
+		 */
+		if ((!input || input->flow_type != old_fltr->flow_type) &&
+		    !hw->fdir_fltr_cnt[old_fltr->flow_type])
 			/* we just deleted the last filter of flow_type so we
 			 * should also delete the HW filter info.
 			 */
-- 
2.56.1

