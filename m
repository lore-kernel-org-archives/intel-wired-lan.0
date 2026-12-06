Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA37606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 23:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=u8yKbqCE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UumxqF8P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E48B606A2;
	Sun,  6 Dec 2026 23:57:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ovuu3VoFIo9p; Sun,  6 Dec 2026 23:57:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9D82E606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796601456;
	b=LNfsZETSZVJxvvsX53F+wogffIAkWiI01gp7iwkJfmx1xXNJKyFTeAcqj4sbOLN3rEH5
	 Sa16zi+z6qALfGbJyp5lwj6zwKaDHxXk268ASAUgZZxQ507SeK8by4tNI6lObLDr+SRWW
	 iPUpmitMn7iSRqL2eW8TDZiqt8MI61lBxbWwDusz115v69TjyD57y6oUKGIPcHS/U2KXM
	 AbEZlNDNhUQa6BmmLEOpxcLq4V6rxTZlwe7TQjv8dsckORX1MX63tDFAw9G5oyHZ8N2ft
	 n7vFcVTT/E2rCAxfer49lecvS7OlNKu8PLLbZ1i13cActr0zep53t/l9SBIaxzlwFFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796601456;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=lZHRbwgkVlJrdOSg9ZxoqAsM1EPZ/0BaC1Uvd7AryNc=;
	b=QoSvCoNSzLUKTAbet66WmyrehkbJPrZ4TpsF1oV54Jd7k8x8uhElp7H+/Mst2uYSzjS0
	 AdAJOl/jlWFTNeoyfEFR5M/IbvkYLQ8hoaLXW9Zk3nKjHy7LXP9Tn0bVZDps0P0W6+ADy
	 QRwRxR3P3bZNZS66oWrw7jJbXHwYjV+PKMseFjJI1l+SOX3lqFBc3554McHIuZm2mfzyo
	 avj+llNRizzN65gQTJBed0xy6SN5Z79+k3odd/iPVbrxeMcWGS7eE19j4YHO7A2JEr+rc
	 hoQBjbWapf+S7/KoV00IWxeR+28EvcGeJJcLQ0UmMKKFHHsMyh1nuHXnd8pn+9cIfXQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796601456;
	bh=lZHRbwgkVlJrdOSg9ZxoqAsM1EPZ/0BaC1Uvd7AryNc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u8yKbqCE+89szkmgw0I/GjT14EHgWyyuV0t0SM0pnjqUS/a/lvSto2Uie0yTNvA7o
	 A7zi8WrgZSha4TewCGu15JBjU5ZU6b/qsOO3t/d5HxADeSOi18Pdkhr8LQydOX1tA7
	 zfm92hc7HvgLGBaZoouzV4Bch8YXov7CmdjLWsInUGAa9FGZq+idyM3AOqNDtJGXCz
	 OJnPZtE1TCD/06v+YQk3ofa/+aGXDUfMzHvgbvBagZsWz4pRaPRXzLhbAw0v4PgIq1
	 LoOjL9Lh4WeHzo+uUESvePTMRD6L/9+L5fbLnpfxEOrxAFrhDKdc/R4YAyQvkLmoFd
	 4RMNGvOMsBQYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D82E606A3;
	Sun,  6 Dec 2026 23:57:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 72699325
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 23:57:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 648544008A
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 23:57:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sWhDEeSHxEA3 for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 23:57:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 99DAF40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122e; helo=mail-dl1-x122e.google.com;
 envelope-from=engineer.jjhama@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=UumxqF8P
Received: from mail-dl1-x122e.google.com (mail-dl1-x122e.google.com
 [IPv6:2607:f8b0:4864:20::122e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 99DAF40079
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 23:57:28 +0000 (UTC)
Received: by mail-dl1-x122e.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so2971879c88.1
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 15:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796601447; x=1797206247; darn=lists.osuosl.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lZHRbwgkVlJrdOSg9ZxoqAsM1EPZ/0BaC1Uvd7AryNc=;
 b=UumxqF8Py5xI4C179KWBu7H+r+fkYnikoY+5AF3hcksmGwueSHX2t3jIIp4M1qyFpS
 pKY0TsHckiLF6OAYbJb4NT8OIOgRR3kzmboqXr43yCY1zzUH8YtdfArjtLOKdvVYuN//
 UjcOdExl6Md1gQFqdeLRDV/4LlaEu3yRHlXdSME+uRfPigJwdcIsiHoRgXjNWYjV7OcA
 hK4E+KYkXJ6NKAyMP4GXOsaZnbJoU3R1ZGU4rGLHE967GZp+C560/q8FH3RXizoVnVpo
 6kzwIqJ1wq6DyFuS5kgpjoxns2pAw7Ul4AOHu79NbLTqQ48MbCe/YEWy2so2oXPkjjzO
 85QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796601447; x=1797206247;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lZHRbwgkVlJrdOSg9ZxoqAsM1EPZ/0BaC1Uvd7AryNc=;
 b=cpUt+1PTNfkp66MB0Q4o8vG9esibD66dI9A5MzJZmpMNZL0alQQiWG1DGMXbd7pb5H
 HFeyhdaACNjs2z+Gcef0jOmypmRrIXBtyeCDX0/ZNpYoxu1J3gFasrT1GUKBXvDDTYQR
 sRypqq6p/iCtV0fsMZ5xuYaV99biYL79HWvvAO8xywpFmqtgPAHbgf/z8kqCXCLgvUKK
 BoLSAEhpleElEDLUVERRqwv8SfeqaXZt8f6o0xQsMDDBzMpSJxmgZCrTZ2Ce838r/O1u
 FK8iNulj0g8xdNYxlE7jhoFhwYwLpELVq9/JJ/wVYLLkNVuPNaR1lKUA3nGxfmZxsj/x
 ei1A==
X-Gm-Message-State: AB4q+uFeQDE1Lw96+nAJ35CP7/Mjx2Md+5OwoFve7QB5U933GluVTCUZ
 aXAvT8cQh3szaqthpbadrbRGl5bR/frpuyeS5Z4nK8CiiHQTce35xYQ8
X-Gm-Gg: AZFdTZfvaSgKKI3frx/weVgW8EkyBPqTiB2URjGJHwQQRV1yIQ3viruTDd8O1ATsbNV
 MaAAgbPlBP6SnLfTwT2QsvZSXvoqj3/lmZWuSc9oRh8VQYlyuexGJSpkZFpy1k7GWalbOHd18iC
 LnyAx6U961uaXjftdJ/mpv4ZsEuc7lmx6JqcM6Hs8zLS1tSM91yrRkBVXnbtSCFm2cX7O42+Ncl
 VM3qcKpmfm2KnPvhSlGspLn1TQmqsoTvN8dzGLKUZxbEdd0EsvBECPrBHzhXgU2MBcVh+Wtvp9B
 YSR8cDAgQuECIPLZ1ljjFZ/Ue4NqLuntIu4CvcMsoBO98j0OxZAlROqqOES0yNMdYdRLMXE56ux
 8QZ+uZvIQrGy+qtkGK0UD+Rg/LYH/KqwI1CIGV3p39osy4IqS7s0WeZ9op8LkQxVVrPSSo1dp+e
 zUXK6Y8X2A0L3Cb0+K/CWT5etONMINMgt7dxpfrz6u3wQQNSl9Km2Wv7U1UaDNB5ErwCuYBnj4v
 zN7wSEv9siftgdSnmsdUNThgpFVBhTJ0rfcRqS81f+vJb3K77Pevbpy1NWqGtB9z8dsMXZ7IAYD
 EyB2qsLv/0qw9hz8d+lmpJUteEQYbKymuxANzAC0wEzg1cW7J8G97PW0WG9t5aLTRXFAObhDyru
 kioycBQRFkQNWG8Q4RUkr6u8gGSx7oq8lzKAqnGlQl94Z3B2kB4J/5UinFyy1zsOXUijYo8MLI3
 nw2DvyBxWP/RQ=
X-Received: by 2002:a05:693c:63ce:b0:387:492c:9c69 with SMTP id
 5a478bee46e88-387521fe48fmr7303494eec.36.1796601447171; 
 Sun, 06 Dec 2026 15:57:27 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521e5626sm31977982eec.17.2026.12.06.15.57.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 15:57:26 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Mon, 07 Dec 2026 08:57:10 +0900
Subject: [PATCH iwl-net v2 1/2] e100: fix use-after-free of the CB list in
 e100_clean_cbs()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-e100-cbs-uaf-v2-1-0bc54dff5d0f@gmail.com>
References: <20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com>
In-Reply-To: <20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ndo_set_rx_mode() can run without RTNL. An unprivileged IPv6 multicast
join reaches it that way since commit 1767bb2d47b7 ("ipv6: mcast: Don't
hold RTNL for IPV6_ADD_MEMBERSHIP and MCAST_JOIN_GROUP."):

  setsockopt(IPV6_JOIN_GROUP)
    __ipv6_sock_mc_join()
      dev_mc_add()
        e100_set_multicast_list()
          e100_exec_cb()

e100_exec_cb() queues a CB under cb_lock if cbs_avail is non-zero.
e100_clean_cbs() frees the CB list without cb_lock and zeroes cbs_avail
only afterwards, so a concurrent e100_exec_cb() writes to freed CBs.
This hits every e100_down(), not only ndo_stop.

Looping IPV6_JOIN_GROUP/IPV6_LEAVE_GROUP as an unprivileged user while
toggling the link down and up crashes within seconds (QEMU -device
i82557b, SLUB_DEBUG_ON):

  Oops: general protection fault, ... address 0xf4f4f0f4f4f4f53a
  KASAN: maybe wild-memory-access in range [0xa7a7a7a7a7a7a9d0-...]
  RIP: 0010:e100_exec_cb+0x219/0x410
  Call Trace:
   e100_set_multicast_list+0xf1/0x2b0
   dev_mc_add+0xb3/0x100
   igmp6_group_added+0x145/0x5e0
   __ipv6_dev_mc_inc+0x60e/0x8a0
   __ipv6_sock_mc_join+0x3da/0x620
   do_ipv6_setsockopt+0x16cf/0x1f80

Free the list under cb_lock, as e100_tx_clean() does when reaping them,
and use dev_consume_skb_any() since interrupts are off there. Publish a
new list in e100_alloc_cbs() under cb_lock as well, so cbs_avail is
never seen before the list pointers.

Found with a prototype static analysis tool I am developing. The
analysis, the reproducer and the fix were written with Claude Code
(Claude Opus 5.5).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 drivers/net/ethernet/intel/e100.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29960762e64a..9408f1528107 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -1849,6 +1849,9 @@ static int e100_tx_clean(struct nic *nic)
 
 static void e100_clean_cbs(struct nic *nic)
 {
+	unsigned long flags;
+
+	spin_lock_irqsave(&nic->cb_lock, flags);
 	if (nic->cbs) {
 		while (nic->cbs_avail != nic->params.cbs.count) {
 			struct cb *cb = nic->cb_to_clean;
@@ -1857,7 +1860,7 @@ static void e100_clean_cbs(struct nic *nic)
 						 le32_to_cpu(cb->u.tcb.tbd.buf_addr),
 						 le16_to_cpu(cb->u.tcb.tbd.size),
 						 DMA_TO_DEVICE);
-				dev_kfree_skb(cb->skb);
+				dev_consume_skb_any(cb->skb);
 			}
 			nic->cb_to_clean = nic->cb_to_clean->next;
 			nic->cbs_avail++;
@@ -1869,12 +1872,14 @@ static void e100_clean_cbs(struct nic *nic)
 	nic->cuc_cmd = cuc_start;
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean =
 		nic->cbs;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 }
 
 static int e100_alloc_cbs(struct nic *nic)
 {
 	struct cb *cb;
 	unsigned int i, count = nic->params.cbs.count;
+	unsigned long flags;
 
 	nic->cuc_cmd = cuc_start;
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean = NULL;
@@ -1894,8 +1899,10 @@ static int e100_alloc_cbs(struct nic *nic)
 			((i+1) % count) * sizeof(struct cb));
 	}
 
+	spin_lock_irqsave(&nic->cb_lock, flags);
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean = nic->cbs;
 	nic->cbs_avail = count;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 
 	return 0;
 }

-- 
2.54.0

