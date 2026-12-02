Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA19606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 07:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=J+AHY3FO;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQqFjW5C
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EEA0D80E21;
	Wed,  2 Dec 2026 07:17:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kze03q0AM_5L; Wed,  2 Dec 2026 07:17:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2217580F24
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796195830;
	b=feies7LWdOpW84L67SlifGEmoM9SMETUOYrFJGzdjJ58IXYJWUMJ20vsPqtitP774gCI
	 ItN0GN2vUhzoeBMmC29kVK+VGrUwBu90R7FhoaAspZTlCVx+7aPcYPqTS2efkVFhYxrXC
	 bh451tPTrekH4O2NQfs0SjfrciGXWzQEhKMM4sAtyOqTHkbzW1PZbe33VHoQn4qFN1ZeU
	 JH6OSiM5f2rIeX0YZcs3LyaYQL5e2OovzOlPVtaTb7oRrh3imTYVLOtM8m0Cp+BAq+y3N
	 KPIMT6qr/aviQBnuRU4Mgxuf0tffaE1fQmmnEUtAVYbj1pjiw0Eh/a8j3Er8wQc/1/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796195830;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dsrWJDaUMWhSCB8XBLm7QecFozdX6bSdx9oEx/+K1GQ=;
	b=frSArlFsPDmzNyMP8BQfLBIOBUOIXz5WFLUUbWW6lmtR35MYJu/QpReC3uXmq7QLCFPk
	 NtZdRJ2JwB8GvpurwW2agiIUGgWB7q/mEFi071lHgHGiyKaZJAKlP4tWmgnw38TdD39g7
	 jN0JIN8FHv6D3lTFwDVRl+jQglCmc2psYSBShFX/b8sCPWH5f56UUkJ3XSIg6dartFd1N
	 9TQ8RWlhE8sobK5W8x9bhoCBDLBgGzRM0ru8LVhXiVTyg2sYSvbRPWrraikKloD0ieAH0
	 ts/QI6VHFIjdEhLA2kqbTJ1Z4HDbh91izheC16VgH6S7Blh8RGEFkjCEt5aOwI4/e/g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796195830;
	bh=dsrWJDaUMWhSCB8XBLm7QecFozdX6bSdx9oEx/+K1GQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J+AHY3FO8XUWu5oRHEaS/y9zZXsQBWiPX+fytoLrRlo0KeKAc1dvdNvkE3Kh0pndg
	 9MSidQf8ShYX2FvqqOvrEBp+BX7zx+puTd/RYGKsAGqSDfexsTfANUykgDzINq9aD7
	 RoJjRCU2TN0JH4shY7IAgf3mSksx+puUmVF2ZKaC/WLZn/88vTI9XOODhK2afLa+f8
	 2l8nOUR/ZlUb3yWims60dNEpEdUz4eQSFC0U+PSJkJG0rXAU2FQkdHhRoWtm6iYtKR
	 MPUH4j+KgK7nX5qYoqkkIWf4wpoBpcpJfS2fdPaleFpIj+VKxxfTNogOFihRCARDh6
	 3zRbbTIu0SIFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2217580F24;
	Wed,  2 Dec 2026 07:17:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D22A427
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:17:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E749E60768
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:17:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5OF8tsGkGT8b for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 07:17:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BD8676069C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQqFjW5C
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BD8676069C
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796195826;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=dsrWJDaUMWhSCB8XBLm7QecFozdX6bSdx9oEx/+K1GQ=;
 b=YQqFjW5CtKMnSwdJr//FaNTl70MBn9p+ps6ioFck+uVWYerpkggA/9MuwjBGVwD+2q2aqf
 7g1+2kSd08mMxlEzmSj/nJ9zFiHJMqXA44t/OTD4nIPUDk4236FtqOItgnBFwBQ3tcWIoH
 lwy/XWeSNPoxiAsWPmPi/dFWVjbIEf4=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-364-tE2RlMBUNZin0bBhR1Rb0g-1; Wed,
 2 Dec 2026 07:17:00 +0000
X-MC-Unique: tE2RlMBUNZin0bBhR1Rb0g-1
X-Mimecast-MFC-AGG-ID: tE2RlMBUNZin0bBhR1Rb0g_1796195818
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6C4BC1935D34; Wed,  2 Dec 2026 07:16:57 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D3CC818088B2; Wed,  2 Dec 2026 07:16:51 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>,
 Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
 Ivan Vecera <ivecera@redhat.com>, Alice Michael <alice.michael@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Patryk Holda <patryk.holda@intel.com>, Rinitha S <sx.rinitha@intel.com>,
 Aaron Ma <aaron.ma@canonical.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net v7 1/4] ice: stop the service task before the PF is
 unloaded
Date: Wed,  2 Dec 2026 08:16:37 +0100
Message-ID: <20261202071642.2527605-2-poros@redhat.com>
In-Reply-To: <20261202071642.2527605-1-poros@redhat.com>
References: <20261202071642.2527605-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: VNLGZU5OO-Fk28zBJ_5a_AKdsG-xMOvglNmCfoWpYsY_1796195818
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit
paths") moved the service task stop and the cancel of the AdminQ event
waiters from after ice_free_vfs() to the end of ice_remove(). Since then
a queued or running service task can still walk pf->vsi[] while
ice_remove_arfs(), ice_unload() and ice_deinit() free the aRFS filters,
the netdev, the LAG and the VSIs. A last run that takes longer than a
timer period also arms the service timer again after the stop at the
end has deleted it, and the timer then fires after the PF is freed.

Stop the service task and cancel the waiters after ice_free_vfs() again,
and make that stop final. The new ice_service_task_shutdown() also
disables the work and shuts the timer down, so a caller that passed the
ICE_SERVICE_DIS test before the stop can no longer queue the work, and
a run in progress can no longer arm the timer after its delete. The
recovery mode branch of ice_remove() gets the same final stop. The stop
in ice_deinit_dev() stays for its other callers. As
before that commit, a devlink flash that is still running when the
driver is removed fails, at the latest when its next AdminQ wait times
out.

This only hardens the removal path. ice_devlink_reinit_down() and the
error paths of ice_probe() and ice_devlink_reinit_up() also tear the PF
down before they stop the service task, all three are older than that
commit and are not changed here.

Found by AI code review. Validated on an E810-C (FW 8.1.1, ICE COMMS
package 1.3.55.0) with a test-only 12 s delay in ice_sync_fltr_subtask()
after it took the VSI pointer, armed right before a promisc change and
rmmod ice. Without this patch KASAN reports a slab-use-after-free in
ice_vsi_fltr_changed() on the freed main VSI, and the kernel then faults
in call_timer_fn() on the timer function of the unloaded module. With it
rmmod waits for the run and nothing is reported. Also tested by removing
the driver during switchdev sessions and with four VFs bound to iavf. No
kernel selftests cover this.

Fixes: 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit paths")
Signed-off-by: Petr Oros <poros@redhat.com>
---
v7:
- The stop after ice_free_vfs() is final now, it also disables the work
  and shuts the timer down, so the work can no longer be queued after
  the stop and the timer can no longer be armed. The recovery mode
  branch of ice_remove() gets the same final stop.
- The message no longer says the stop in ice_deinit_dev() deletes a
  timer, the shutdown already did, and it names the error path of
  ice_devlink_reinit_up() among the paths that are not changed here.
- Dropped the Reviewed-by tags because the code changed.

v6: https://lore.kernel.org/all/20261130132107.1177185-2-poros@redhat.com/
v5: https://lore.kernel.org/all/20261127085714.1207361-2-poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice_main.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 47c6798c97e8f1..b05eda1bf50ae7 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -1707,6 +1707,22 @@ static int ice_service_task_stop(struct ice_pf *pf)
 	return ret;
 }
 
+/**
+ * ice_service_task_shutdown - stop the service task for PF removal
+ * @pf: board private structure
+ *
+ * A caller that passed the ICE_SERVICE_DIS test before the stop can
+ * still queue the work after it, and a run in progress can arm the
+ * timer after its delete. The PF is going away, so make both
+ * permanently dead, nothing restarts them.
+ */
+static void ice_service_task_shutdown(struct ice_pf *pf)
+{
+	ice_service_task_stop(pf);
+	disable_work_sync(&pf->serv_task);
+	timer_shutdown_sync(&pf->serv_tmr);
+}
+
 /**
  * ice_service_task_restart - restart service task and schedule works
  * @pf: board private structure
@@ -5375,7 +5391,7 @@ static void ice_remove(struct pci_dev *pdev)
 	}
 
 	if (ice_is_recovery_mode(&pf->hw)) {
-		ice_service_task_stop(pf);
+		ice_service_task_shutdown(pf);
 		scoped_guard(devl, priv_to_devlink(pf)) {
 			ice_deinit_devlink(pf);
 		}
@@ -5387,6 +5403,9 @@ static void ice_remove(struct pci_dev *pdev)
 		ice_free_vfs(pf);
 	}
 
+	ice_service_task_shutdown(pf);
+	ice_aq_cancel_waiting_tasks(pf);
+
 	if (!ice_is_safe_mode(pf))
 		ice_remove_arfs(pf);
 
@@ -5407,7 +5426,6 @@ static void ice_remove(struct pci_dev *pdev)
 	ice_deinit_hw(&pf->hw);
 
 	ice_deinit_dev(pf);
-	ice_aq_cancel_waiting_tasks(pf);
 	set_bit(ICE_DOWN, pf->state);
 }
 
-- 
2.56.1

