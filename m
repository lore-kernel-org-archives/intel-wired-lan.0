Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FDE606A321
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 23:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=af8u7KKj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=optBsh0m
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C90360673;
	Sun,  6 Dec 2026 23:57:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZbysChHX5t8j; Sun,  6 Dec 2026 23:57:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DC0916067E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796601454;
	b=AkutYywpO4r7W//NpLY+VioeeL9BRoJ5dqFDYK2mfqsY1uWXdTbWVBpB/ql7RhNnl/iP
	 2VHDgdgpWosyeaaCHGfy7YH9nGj2LQMUdPVn+b8e5AdWiG6NonEANuAljVygydfiNPRw+
	 2zHBMAIfLzysYNEn7ceeVCHbm49JbDc0vC3CVTl2uRGI4RXkw+yI7OMPjoIK0XSAlHv4C
	 rU0qlYHTRNPTPC0xkbSq2tbQgMK+cYq91xP8qliSjleHoSW8rlgEPm8UG5j37uaKoKnD1
	 7dxA9d5Ufg8GHgqOsCTFcPITD9uK/+orT8zoRji4/M9o/a8wdWNnsYyRu954pU86TVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796601454;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=MCqdknk3+MKXZGHkOequ4oXZRQ5aBVP2drB82E3RXDU=;
	b=kFYG3lklChiJfWcCBOKuzrweTENUUVwn2q1Mve2j5T2k2qvlJeuhCZXdAAxQK9NJXg89
	 P1od91Mpy8HmlOLTZGeqZQYWIvXwYvVVYIW7IRXE/ci+t6fr+z9j0+Fwo427b8CZiB4v9
	 dDNJrK0NoijWt48g+lu1dx7aotfgMdNpaKmLfSj7eibK/9gTUxRnapRb0WpQzL9ZOuBHJ
	 WfMA/ulhg5lAykY7Gz4AFUcmTGLVWae43eIcCIu39EgbVOd14E/gupVWGLsftignvl5H1
	 R61R+IuIE204l1jOpUyEz7RcXNgld0xRCFeydQm02tsvvywYa2CWb7CYom9H8JU6ExQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=optBsh0m;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796601453;
	bh=MCqdknk3+MKXZGHkOequ4oXZRQ5aBVP2drB82E3RXDU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=af8u7KKjCOyfYY/5A3hHNVpkVPVMAjo5cSa6e951Yhx9rsOYFa9PzstYLcVhq8m4Q
	 GdAVjkHDBQiPsENC5bAcrwR1YwEb9k61wzuCs0+MW5MKEWt3b0fqxiGnAFfTpCjaQ0
	 T8WVqv2PSaO7uNtyKINIKlE7X9LeA+ZByWoc6CRennySMJmKw6q+6zKSb8YIaQYFaC
	 dJZQRILoGhZ1OBOR9PVaWGMcNGnXV0ADKBHuobmmqiQkmbni8mZ8RdqlRg8outrgwh
	 NRpdYncgIXdhUa5MHAS5el9duD4e/waCoMORrLBCC5gVinzP34+7Mo1+LW1ASWiu6Y
	 mMXQwvJJOu3FA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DC0916067E;
	Sun,  6 Dec 2026 23:57:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 92451325
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 23:57:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 783BF6067E
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 23:57:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dT4YXof6wjA6 for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 23:57:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C5C1360673
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com;
 envelope-from=engineer.jjhama@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=optBsh0m
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com
 [IPv6:2607:f8b0:4864:20::132f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C5C1360673
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 23:57:31 +0000 (UTC)
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-386c71feeeaso3529223eec.0
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 15:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796601450; x=1797206250; darn=lists.osuosl.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MCqdknk3+MKXZGHkOequ4oXZRQ5aBVP2drB82E3RXDU=;
 b=optBsh0mLUhsQdu7ksLwKxF/+PD0Y0hd0Cc8pcl8fyPx+Ue/pduAsVrHjitVWsvs3S
 MKie2V7iEoyNLn9d1NdqkQvkwQFxcO6oe9kqOM6f1PxMxCm+lOW+40TcerprdXcR6pTD
 nVPaT4glhTsab5vmXqKyaFPI397/ZUrxGUyErcthEb3YYZnoY4bpIoFNGUnIu5Dg9htZ
 JcZHYrfKMv1Hm9NYMf78ce+e7QIpaQjGwHQk0tpEcggNS8+44MihqThk55wQEHWaMaAn
 tJcmtYLSK3yaSYTYbed0yjM2QNigGW+pd6TMlUy1iFeuTAH1ykscDK/+6lk9JzRNSPmo
 I89A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796601450; x=1797206250;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MCqdknk3+MKXZGHkOequ4oXZRQ5aBVP2drB82E3RXDU=;
 b=HGoz3S0QXiY5Mp8jMxGB0hHdDfq2bZ8KHTc64d4dpjTiYoXifVURAlr7GTS2+6YZT0
 7sZFzbARIN9yFkONdxxTBF16+jl7hmeuNw4XK/uZWAt4OeO/n0ea6FRnPDmQ4TcAqzO7
 sHPlW0xIaIIjh7q91T6QD/Cz+xo6Rt/oIE5LgEACtakNxwr5kKSW+2zb5+Wa7VV+WK+6
 ypSLkGfef4MFVtngUDl1Ik33qNt2TI8nJ8pN5ncjexzbQi9l2owO6ML0iHGPz1sZZkq8
 YpuoDj4B+yC6O+HXPHrUs4UTYL2QCK4uktIhdiFIyz9GsgnV/pvQ8FNKOXz6aQrse3nU
 AlPA==
X-Gm-Message-State: AB4q+uH+7jnHf/TIWFHjMkpHnLhWa/QPwsKXOtMOc/UtT+uTwOnN5h38
 dagk1Bw+7LkiZU4sAeO4UzLojh0ZiKTkrpx/JedqQ1uTz1nJcEdn5qZlVjvu2A==
X-Gm-Gg: AZFdTZdgDXMCYMFmQc6CFPaMEVBb4SZUjY7x31VcZ182oVwxIl/HtlVoyF1ykN6vf3M
 BQAf67H8TyNwnh0VKLLBqU/ir/PRxK4YpltEnkiq/WgLwMX+4h5RE49VQQxgqY6gd0eRIsDfxbP
 UNVKThUgWzFcC2FVzLJqXUMhsrQMl7NpArG1fQb3RPc1u7cMisqOtySRF3P/IdpmGtFCba38irf
 0v1Br9hY5YcsixyruJF0EBF6WuiKPzKLTcoHL96XlfjTiGHQCIyxyOg+wD1ZqtYmVWpbPiXGpGm
 UZzojuUde4RdDQkWhxa9sei0Jc4asp8n/JHekzfRC/gUD6pQUvac8Q4gZXUshL8lmMKSJ2SsTEl
 K37btW4Kc/0HfNDxEeDIU7hKyqa2+5C3Ot/lQABaKFpQ5Iiwiq2LnUrGKWESeR7P5Vs+4iqs+4L
 FyLZsrX+MAoh0LjA0gvWKunb9lltvkLaS2edNsCJZ+254OqCo5HBdRUteJrBCKgq1KUUO6TacR9
 0vR/GSJBEFKVD2ZgfTXq8ZUeC1rXHfgWi5V69YNUB1kVxuHmrD0vZNmNGdGkh9Hz+Qwo8v1HYFd
 2hQQumFnXLrh8hO+778v/kOGL7P4+FAG0VLC4bVliORe9kNBMJVdSpm6h/kJGrd3xi2H2haFCpF
 iCAsllIMTCwuaXdqZQ0nTzz+yXzbb0TrPMxYtdme4UHgB6bNG1vocGgf4AJ5WSJUS1dMHA0alW0
 BvAo2a7dQ1Dbs=
X-Received: by 2002:a05:7301:fc8a:b0:375:7be3:1bbd with SMTP id
 5a478bee46e88-387521b3c56mr9098677eec.23.1796601450420; 
 Sun, 06 Dec 2026 15:57:30 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521e5626sm31977982eec.17.2026.12.06.15.57.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 15:57:30 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Mon, 07 Dec 2026 08:57:11 +0900
Subject: [PATCH iwl-net v2 2/2] e100: fix NULL dereference in
 e100_tx_clean() from netpoll
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-e100-cbs-uaf-v2-2-0bc54dff5d0f@gmail.com>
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

netpoll can call e100_tx_clean() while the tx timeout, ringparam and
self-test paths run e100_down()/e100_up() with the device still up.
cb_to_clean is NULL there until e100_alloc_cbs() publishes a new list.
With netconsole on e100, the first "ethtool -G" crashes:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:e100_tx_clean+0x8b/0x5d0
  Call Trace:
   e100_netpoll+0xa8/0x120
   netpoll_poll_dev+0x1ea/0x500
   netpoll_send_skb+0x4c2/0x770
   netconsole_write+0x2e2/0x650

e100_clean_cbs() and e100_alloc_cbs() update cb_to_clean under cb_lock,
which e100_tx_clean() holds, so it sees either NULL or a valid list.
Skip the walk when it is NULL.

Found with Sashiko (netdev AI review). The reproducer and the fix were
written with Claude Code (Claude Opus 5.5).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 drivers/net/ethernet/intel/e100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 9408f1528107..a751b88674bd 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -1814,7 +1814,7 @@ static int e100_tx_clean(struct nic *nic)
 
 	/* Clean CBs marked complete */
 	for (cb = nic->cb_to_clean;
-	    cb->status & cpu_to_le16(cb_complete);
+	    cb && (cb->status & cpu_to_le16(cb_complete));
 	    cb = nic->cb_to_clean = cb->next) {
 		dma_rmb(); /* read skb after status */
 		netif_printk(nic, tx_done, KERN_DEBUG, nic->netdev,

-- 
2.54.0

