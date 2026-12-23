Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372A9606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 19:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=TH8MJXIp;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OfoKHXwE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17FCE40B95;
	Wed, 23 Dec 2026 19:51:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UOh7sFoMql0o; Wed, 23 Dec 2026 19:51:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 728E540B85
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798055484;
	b=c1P3LhNMz0T/xBgtaY3lnfBeTFbcH/4dTcM9OeSwUvlNJcl6QReRBlyg45f1fcKHvECp
	 tN/V59B3bHApyfu5KkK0Acu4cqPtOqApFIpRCjs6GCct4KJkoF0s6/4kvfQsquR8+DQ8a
	 W7rasxEX6HnBhrJvEZqTTuFpnfoZR5MMnB6d6teF6DsQ6RW4hoRVQHrxq45oqxsCmh6WW
	 4Ce2iDnISvYIWBmMC79zbm9uQiYq9YO5TntFacwgR7t4LYdAlVuc5tLunlsB8dTdHFN2J
	 iFxJYD9HMGwsVx/1kJ92WsOa/j9ZpLYtoqX4SmoDc9lrmMhBH9obh632i+FFVRwRo6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798055484;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PLQZqObBlfVz3jyZplaahmDsUQDcsVlhxSFOaYhVubI=;
	b=mMlMqXFQxxBw/U2h/+Tl73dA51X9y19XFhx+UOFMhb5oRTSkPURzysYRH53i9bhE4OCW
	 pnJYD517Zwv7wkp8BTQRq1f++3vNNpHr+rxku6VB3Om0ER9gZdy57EAg+x0XmL+MfXG4C
	 awwEvn/x+cZ6JoK7d912y2XIGoRqsGeWc0McEXm8ucfSbKpRmxEv9lYmntzZjm+E+I5sd
	 bcoPAW8v/mqKIH5/i3bm8rSSycUK8Q9T4L5/8N983Mbg8ypLEXoZnLsMfi/hpv2gANFTI
	 58pGZ62hmH4c5G7MoX+jFJUWbU5kuERPhxbhYs2OdyRXvrUIjwFkzzemgxPYyJM/iOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798055484;
	bh=PLQZqObBlfVz3jyZplaahmDsUQDcsVlhxSFOaYhVubI=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TH8MJXIpjQU8hvFxhVch2hkaPzSLRpEsynFI77gy1dKFHSpMd30lF5wbHWc8F/erT
	 t4BC/KjOKJ+y4JFCOjjg4sNdSg8nAoJr7BxYiGG41s5HpNthl62kK7cPpMdZNGWHiY
	 8Or8CYUF9Ngi/wQo5IVjIEalGGq4fK32Zt6ODdyBOsi8oMUBVexL6FP+0D5vkrTsKe
	 KVyc168RMlB9BSGVGk2jTDjx7R7OF4SX/6KO7AwUtX3jv6f8bJubQ2WEIy7AGPdsPu
	 4rD/k8Kvte8jlwLvA9S68JEH9NiDu79ntW2DEESkMrth4AWBMykD/wxGFJ5QCM8Ine
	 B88QO/5QI54SQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 728E540B85;
	Wed, 23 Dec 2026 19:51:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1385E345
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 19:51:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0358F402CB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 19:51:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rcBUTnUFKXOj for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 19:51:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5A7AD40149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::445"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::445; helo=mail-pf1-x445.google.com;
 envelope-from=3osysaw0kajyh0j7e3fh8o0da6ee6b4.2ec@flex--rathodpriyank.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=OfoKHXwE
Received: from mail-pf1-x445.google.com (mail-pf1-x445.google.com
 [IPv6:2607:f8b0:4864:20::445])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5A7AD40149
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 19:51:21 +0000 (UTC)
Received: by mail-pf1-x445.google.com with SMTP id
 d2e1a72fcca58-8f238eedbceso1876639b3a.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 11:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798055481; x=1798660281; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PLQZqObBlfVz3jyZplaahmDsUQDcsVlhxSFOaYhVubI=;
 b=OfoKHXwEnQn6e/0v9YX6QuxyBRs0zgBQmw3pANmv1CKPVcTnohbTwhsQMIPibwDt80
 9EOYdZodOfTA288r64/Cs6tmOILhiRUbslG3Q4j49Hy0uBiTC2gyewXY4TZlTWlsXiPO
 g3BIkdrorV/MliNVFXjUx1ygut5eZF72K7Bl5K5dx7FJNx/mUcDIcx2jgMwxZiuY2qll
 rHCCO/M3Bd3PD+um4EPAQ4zQfAuZeOc4ff3Etb4LXOFQzHQ67kLzCqyQJQma93hk4OT6
 wBh4IWKQZH9/0iddXmDhcmTcxBNoMqZOb/qScLcAWQFfSNq/WI9lMsVV6tHNq/2HbxPl
 JKfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798055481; x=1798660281;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PLQZqObBlfVz3jyZplaahmDsUQDcsVlhxSFOaYhVubI=;
 b=T3ltMJtERdrMFoTcqN2gImJBlHEAVXR2KzNJmPV4fnao6eGkU3wN4Cnbz5bFAPGLBW
 u2TZUR39SrcmJ7qR53M0jR0E0PsDEoWWxZaZwgMwqzku+qVhdKXwzKvMAlxcA74fckC9
 MWrUCeTsVzlQj+ctb8N+/3sRw4+N7n14RZBF1f0vgGnbormrGhk7HBtkC6AkURL0yfpP
 1hpLyytG3euSty2+fVpygdbTUlv1MF22INR59wI0bQzwlb9AamN6uWs5CVXtOir+rDo5
 w8uC5UYpEnRjB9TRXWfW2V7G7rSU5y4Pmnw6DGf2xQKIMX++rP2FBUbxgzb12XQXRVvR
 gwfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHLo3aoAdUFm2//sLZDwsFx1ulrowWs1UtmIQIH9ThPbEidWCPe5iEWxgG/7DddQVqjdMWu9FdQ93bna5tosC8=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFMcb192fqySqHmMCz+52Wto9GjaSCXEsah0jmzNkSW8LUeNEhi
 /0N/b0ZwkSmgW0Ia2DEtizE2xTAQF6pUoCa3Jvo0Ytr3thOg0icRrKocAkRjbEGDoLjv6DytE7g
 tWlifD4sSkuao3dgVieqeCP+CIJqRehJWtw==
X-Received: from pjbhj4.prod.google.com ([2002:a17:90b:40c4:b0:3b9:13bf:2e87])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4403:b0:3b9:c279:8b64 with SMTP id
 98e67ed59e1d1-3bbbb7c79cbmr5744233a91.50.1798055481070; 
 Wed, 23 Dec 2026 11:51:21 -0800 (PST)
Date: Wed, 23 Dec 2026 19:51:20 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223195119.2710925-2-rathodpriyank@google.com>
Subject: [PATCH iwl-net] idpf: do not use WQ_MEM_RECLAIM for vc_event_wq
From: Priyank Rathod <rathodpriyank@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>, intel-wired-lan@lists.osuosl.org
Cc: Emil Tantilov <emil.s.tantilov@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Pavan Kumar Linga <pavan.kumar.linga@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Marco Leogrande <leogrande@google.com>,
 Manoj Vishwanathan <manojvishy@google.com>, 
 Brian Vazquez <brianvv@google.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-27.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During a hard reset on adapter->vc_event_wq, idpf_vc_event_task()
unregisters the irdma auxiliary device, which flushes ib_wq
(!WQ_MEM_RECLAIM) and triggers a check_flush_dependency() warning
because vc_event_wq carries WQ_MEM_RECLAIM.

vc_event_wq handles device initialization and hard resets, not memory
reclaim. Drop WQ_MEM_RECLAIM while keeping WQ_UNBOUND, matching commit
4d159f7884f7 ("ice: Do not use WQ_MEM_RECLAIM flag for workqueue") and
commit 2cc7d150550c ("i40e: Do not use WQ_MEM_RECLAIM flag for
workqueue").

Fixes: 9a5b021cb818 ("idpf: convert workqueues to unbound")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Details:

Commit 9a5b021cb818 ("idpf: convert workqueues to unbound") added
WQ_MEM_RECLAIM alongside WQ_UNBOUND, although vc_event_wq originally
used flags 0 and is not on any memory reclaim path (per
Documentation/core-api/workqueue.rst, only workqueues used in memory
reclaim paths should set WQ_MEM_RECLAIM).

Call chain hitting check_flush_dependency():
  idpf_vc_event_task() [on adapter->vc_event_wq]
    -> idpf_init_hard_reset()
    -> idpf_vc_core_deinit()
    -> idpf_deinit_task()
    -> idpf_vport_dealloc()
    -> idpf_idc_deinit_vport_aux_device()
    -> ig3rdma_vport_remove()
    -> ib_unregister_device()
    -> ib_cache_cleanup_one()
    -> flush_workqueue(ib_wq) [!WQ_MEM_RECLAIM]

Caller audit: I checked all callers of vc_event_wq and vc_event_task;
none call flush_workqueue() or flush_delayed_work(), and only
idpf_remove() and idpf_shutdown() call cancel_delayed_work_sync() in
process context.

Steps to reproduce (reproduced on bare-metal x86_64 and arm64 hosts
running a 6.18-based kernel with idpf and irdma bound):
1. Bind an idpf PCI function and bring up its vport so irdma attaches
   to the RDMA auxiliary device.
2. Trigger a hard reset handled by idpf_vc_event_task() (e.g., via a
   device reset detected by idpf_service_task(), a TX timeout, an
   RDMA-requested reset, or PCIe DPC recovery).
3. Observe the warning in dmesg:

     workqueue: WQ_MEM_RECLAIM idpf-<bdf>-vc_event:idpf_vc_event_task is flushing !WQ_MEM_RECLAIM infiniband:0x0

Testing: I verified the equivalent change on bare-metal x86_64 and
arm64 hosts running a 6.18-based kernel (including hosts that
reproduced the warning without this change, tested alongside other
PCIe error-handling patches), observing 0 occurrences of the warning.
I have not booted this patch standalone on mainline iwl-net, and
verified it with checkpatch.pl --strict and W=1 C=2 builds of
drivers/net/ethernet/intel/idpf/idpf_main.o on x86_64 for both
CONFIG_IDPF=m and CONFIG_IDPF=y (0 warnings, 0 errors).

Scope note: I left init_wq, serv_wq, and stats_wq untouched to keep
this fix scoped to the observed warning; I can drop WQ_MEM_RECLAIM
from those in a follow-up or v2 if preferred.

 drivers/net/ethernet/intel/idpf/idpf_main.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index 21be83dc82b1..e90f5b2350f5 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -332,8 +332,7 @@ static int idpf_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		goto err_stats_wq_alloc;
 	}
 
-	adapter->vc_event_wq = alloc_workqueue("%s-%s-vc_event",
-					       WQ_UNBOUND | WQ_MEM_RECLAIM, 0,
+	adapter->vc_event_wq = alloc_workqueue("%s-%s-vc_event", WQ_UNBOUND, 0,
 					       dev_driver_string(dev),
 					       dev_name(dev));
 	if (!adapter->vc_event_wq) {

base-commit: f9a8dc781b306222ea9e46d9128d067befdded7b
-- 
2.98.0.rc2.307.g244b56dba8-goog

