Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6285660A2620
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5rCk8s1k;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SEtAmFpN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4598582117;
	Wed, 16 Dec 2026 10:24:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vacvOQ8-B0Wd; Wed, 16 Dec 2026 10:23:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9BBFE820FE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416638;
	b=EE0DOitq5gGdWTAsWjGzuR98Xb44jZTwx4go2oQOsgAiexGWw1LG9YdD4wrbrC0gqLm8
	 jLRXnKjkEoEX+hEqBJc11JFOheYNbmOBiFqgu2Y3rsdYk8MWKkZe3jBRkS/h/zehPVIuM
	 bm8AN1tVU3E1lF3Ft0D0gsBQy3+4d2EASCaydSRSIP03tWbzyauY35dZ7LF1XCBezcYTG
	 IxndWKVhf6il/76UVC2KGWcBTXFhMt3pWKyPGeuPKOfGxQgCMNeRjAo3jNLXb9GqCG3Xb
	 WHmly5rcwCPcg3rH+/BhGi6WJK82CATKBSX0NDWOuSupfNQeGqKSCKt4RH7Pe3mNfBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416638;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kFKmAwdNxPsd3XCnPJyOI1Oiyo+zOuJ0JsU8wcYXwE4=;
	b=TwyonE8iD2IAGruUZejMiW+FjMLZFQ/gicIXZGplcP8hLbTSaOmJ/C/TlsDWb5tdvUsC
	 j1oMTrf/KyTAi7BYWhRhoyHi6N6ITBCybmZccQ5zVtvaMDxAO878jbD9Iw+pGjEO2f+4k
	 6dgIAFS8h0TnMf5MGDewhUA5w+EEEJDMM/eJw4DBwMkc2qvULhHSeOCx1seLrHrZ/DAkn
	 a6PGQCrBwAmq0SkioeTqolg7Xvkfgm4u4gMRQZ7rbsg8PUdP+FgZYEsbReQq2457LBsfY
	 IKL6OcKzEjH6srYY4INb67jXBwFujgD6b5O0wJ//OpIO3ZwlDWSHrWaWkLwXU/3icoQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416638;
	bh=kFKmAwdNxPsd3XCnPJyOI1Oiyo+zOuJ0JsU8wcYXwE4=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5rCk8s1kzdw6Hy1QueElQ/ZJXV0luZkTTw8g5t6zl73i9ZBp6nUiH+b8k5KHC2eMX
	 teSQiGWVqgK8XjIHxvRRcR3Gf6Aib1tOlpVJKodv2y2i6zWgRIh4vuqDvdOUY7uif/
	 YUp0cz/eaO21N2dhJN1vufa0ScVLpsIe7qlyQuKVc/Zkt0569c46JIo4obOUng69Qd
	 ulsC2UZhQa4wwXh+YLi1jcIW6S1pteFnYs1gk3HIR2D/bj4t1uWyI9vLctFLT+LbCf
	 9qzE1HrpatqI0jOMdr9NGAapUMs/c1OcwUTHJPyFgNv7lDDX85wJ4Q1kNa2IwKlip/
	 Tz43UnU3Ho4oQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9BBFE820FE;
	Wed, 16 Dec 2026 10:23:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F9E21BF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 25DE06064E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SKVhzyu_4Iel for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:23:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 22CDB60DE0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::845"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::845; helo=mail-qt1-x845.google.com;
 envelope-from=3twyiawukd2wcdkxsqyyqvo.mywsxdov-gsbon-vkxvscdc.yceycv.ybq@flex--stani.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=SEtAmFpN
Received: from mail-qt1-x845.google.com (mail-qt1-x845.google.com
 [IPv6:2607:f8b0:4864:20::845])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 22CDB60DE0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:50 +0000 (UTC)
Received: by mail-qt1-x845.google.com with SMTP id
 d75a77b69052e-5363763b556so28953291cf.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 02:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797416629; x=1798021429; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kFKmAwdNxPsd3XCnPJyOI1Oiyo+zOuJ0JsU8wcYXwE4=;
 b=SEtAmFpN16ZPOrMKijlYfP5AXRVO2gwcFJa8acVg0fvheUK2vrXmJ9HYPiFhKgrwn/
 jbvrttXdLQb90HN1sjxU5iezP71wlo4Gmsqz+aR/VhLTaEGrF9xrDZy49EL6k+KNYDAY
 C0OdzBJI9xOjJCVqsOKpjOmOsASCzXI70TZPiHKBLjbYqrZsqg/4bUHYj2euNT4ipeTL
 Ysj08dSjypu/P0JRP+mdgshGCkc1JfXoX9LOVHFmCB/aDeGz4QbEic3hIU5C0aOUAfAb
 U6HztOg/e8+dK19OOkHrJWbILq+/er+/Cc+boSx+7V1ex4oNVbuWKAeSMpDDVY0Zd+2n
 pg6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416629; x=1798021429;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kFKmAwdNxPsd3XCnPJyOI1Oiyo+zOuJ0JsU8wcYXwE4=;
 b=k15JP42A/gPRagv985AUnWY/zZkmLpCdDGrOQlarskcei9oKpZrJxYIFbfP/0XWo0F
 2QJajt6YNyYXWcXq/j9l05U4ru57Ojw9vHjA3bcZkUCEEW1BUyLQubLNWXspUjoCh5aI
 fxbAhcXeHtLR8QFvC34yZcX87yh6MfrfwII45EPikz+t+ycCbcF22r5N57JYIKha3k/9
 2yED5KlA6PaXdt8RJ9ZWFt/LIDwbnfiK7cqozc5sUnDq70VFP4yThs72FoWwhr1cTlPs
 8Hy1xIqGrrGE2a4EwSz3Z85r3zhuKRFlveD+/Wg8pMtDxmLtkbSPRFlevvdD2yY4uS2A
 u7Rw==
X-Forwarded-Encrypted: i=1;
 AL+hErEJva8G6kiQIINJ1Ixw4jprefKS3fWnh/phdcVhQLTcBvvewaDFIlp8/i9VoNJIQwtapezEov1pGNUmEfmSUMA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEE1/BrnrXHXMuO5+cTJ0ls9CGVv1Hik/6ldUCEY21cr2bVpXzA
 tzpmtYE/sK/I41V033scs0qx5E+idxchjynAZqStY+PwUM/75mG3Ftv2UgYlyjF1vztd7dkWhM/
 rMA==
X-Received: from qtcpx4-n2.prod.google.com
 ([2002:a05:622a:e304:20b0:55f:5a2d:8a93])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5e4d:0:b0:560:4178:1bd7
 with SMTP id d75a77b69052e-5604178241amr19803081cf.67.1797416629383; Wed, 16
 Dec 2026 02:23:49 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:31 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-15-stani@google.com>
Subject: [PATCH iwl-next v2 14/14] idpf: psp: add psp tx key registration
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Sridhar Samudrala <sridhar.samudrala@intel.com>, 
 Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Daniel Zahka <daniel.zahka@gmail.com>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add idpf_psp_queue_insert(), which queues a TX key for insertion:
- The key reserves a SADB entry, released if the insertion fails, or
  once its SA index was deleted. An SA index that couldn't be deleted
  keeps its SADB entry, as does the SA index of a late insertion reply
  until it is deleted.
- New TX keys are refused with -ENOSPC once the SADB or the insert
  queue (IDPF_PSP_INS_QUEUE_MAX keys) is full. The RX SPI allocation
  isn't refused then: an RX rekey needs no SADB entry.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 55 +++++++++++++++++++
 drivers/net/ethernet/intel/idpf/idpf_psp.h    |  2 +
 .../net/ethernet/intel/idpf/idpf_psp_def.h    |  4 ++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   |  4 ++
 4 files changed, 65 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index bee8577845d6..795649798d37 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -11,6 +11,9 @@
 /* Delay before the PSP work sends again a request that couldn't be sent */
 #define IDPF_PSP_RETRY_MSEC		100
 
+/* Maximum number of TX keys queued for insertion */
+#define IDPF_PSP_INS_QUEUE_MAX		1024
+
 /**
  * idpf_queue_psp_work - Queue the PSP work
  * @adapter: private data struct
@@ -227,6 +230,7 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 	psp->del_stopped = false;
 	atomic_set(&psp->keys_removed, 0);
 	atomic_set(&psp->keys_lost, 0);
+	atomic_set(&psp->sadb_used, 0);
 	spin_unlock_bh(&psp->del_lock);
 
 	/* The next PSP device starts at generation 0, the master keys of the
@@ -244,6 +248,7 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 	atomic_set(&psp->keys_inserted, 0);
 	atomic_set(&psp->insert_errors, 0);
 	atomic_set(&psp->insert_late, 0);
+	atomic_set(&psp->keys_refused, 0);
 
 	WRITE_ONCE(psp->enabled, true);
 }
@@ -449,6 +454,8 @@ void idpf_psp_tx_key_failed(struct idpf_adapter *adapter,
 			    struct idpf_psp_tx_key *key)
 {
 	atomic_inc(&adapter->psp.insert_errors);
+	/* The SADB entry reserved for the key wasn't used */
+	atomic_dec(&adapter->psp.sadb_used);
 
 	spin_lock_bh(&key->lock);
 	if (key->idx == IDPF_PSP_IDX_IN_PROG)
@@ -456,6 +463,54 @@ void idpf_psp_tx_key_failed(struct idpf_adapter *adapter,
 	spin_unlock_bh(&key->lock);
 }
 
+/**
+ * idpf_psp_sadb_full - Check if new PSP TX keys must be refused
+ * @adapter: private data struct
+ *
+ * Return: true if the SADB or the insertion queue is full, false otherwise.
+ */
+static bool idpf_psp_sadb_full(struct idpf_adapter *adapter)
+{
+	/* sadb_entries fits in 26 bits, see idpf_psp_negotiate_caps() */
+	return atomic_read(&adapter->psp.sadb_used) >=
+	       (int)adapter->psp.sadb_entries ||
+	       READ_ONCE(adapter->psp.ins_queued) >= IDPF_PSP_INS_QUEUE_MAX;
+}
+
+/**
+ * idpf_psp_queue_insert - Queue a TX key for insertion into the SADB
+ * @adapter: private data struct
+ * @key: the TX key, with its SPI and key set
+ *
+ * Reserve a SADB entry for the key and queue it for insertion. The PSP work
+ * inserts the queued keys, see idpf_send_insert_psp_keys(), and releases the
+ * reference taken on @key once the insertion completed.
+ *
+ * Return: 0 on success, -ENOSPC if the SADB or the insertion queue is full.
+ */
+int idpf_psp_queue_insert(struct idpf_adapter *adapter,
+			  struct idpf_psp_tx_key *key)
+{
+	struct idpf_adapter_psp *psp = &adapter->psp;
+
+	spin_lock_bh(&psp->insert_lock);
+	if (idpf_psp_sadb_full(adapter)) {
+		spin_unlock_bh(&psp->insert_lock);
+		atomic_inc(&psp->keys_refused);
+		return -ENOSPC;
+	}
+
+	atomic_inc(&psp->sadb_used);
+	idpf_psp_tx_key_get(key);
+	list_add_tail(&key->ins_node, &psp->ins_list);
+	WRITE_ONCE(psp->ins_queued, psp->ins_queued + 1);
+	spin_unlock_bh(&psp->insert_lock);
+
+	idpf_queue_psp_work(adapter);
+
+	return 0;
+}
+
 /**
  * idpf_psp_set_config - Set the PSP device configuration
  * @psd: PSP device
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.h b/drivers/net/ethernet/intel/idpf/idpf_psp.h
index 0b2ae019b4a0..377cd4889f51 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.h
@@ -59,6 +59,8 @@ void idpf_psp_tx_key_inserted(struct idpf_adapter *adapter,
 			      struct idpf_psp_tx_key *key, u32 saidx);
 void idpf_psp_tx_key_failed(struct idpf_adapter *adapter,
 			    struct idpf_psp_tx_key *key);
+int idpf_psp_queue_insert(struct idpf_adapter *adapter,
+			  struct idpf_psp_tx_key *key);
 
 #else /* !CONFIG_INET_PSP */
 
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index e503f3cd6cfe..ea8ddde5cee2 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -127,6 +127,7 @@ struct idpf_psp_rx_key {
  *		  see idpf_psp_insert_timeout()
  * @ins_list: TX keys queued for insertion
  * @ins_queued: number of keys in @ins_list
+ * @sadb_used: SADB entries used, or reserved by keys queued for insertion
  * @keys_allocated: RX keys allocated
  * @keys_inserted: TX keys inserted into the SADB
  * @insert_errors: TX keys whose insertion failed
@@ -134,6 +135,7 @@ struct idpf_psp_rx_key {
  * @keys_removed: SA indexes deleted
  * @keys_lost: SA indexes that couldn't be deleted
  * @del_retries: SA indexes retried after a failed deletion request
+ * @keys_refused: TX keys refused, SADB or insertion queue full
  * @psp_dev: the PSP device, see idpf_psp_register()
  * @caps: capabilities of @psp_dev
  */
@@ -170,6 +172,7 @@ struct idpf_adapter_psp {
 	struct timer_list insert_timer;
 	struct list_head ins_list;
 	u32 ins_queued;
+	atomic_t sadb_used;
 	atomic_t keys_allocated;
 	atomic_t keys_inserted;
 	atomic_t insert_errors;
@@ -177,6 +180,7 @@ struct idpf_adapter_psp {
 	atomic_t keys_removed;
 	atomic_t keys_lost;
 	atomic_t del_retries;
+	atomic_t keys_refused;
 	struct psp_dev *psp_dev;
 	struct psp_dev_caps caps;
 };
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
index 846d5047cbfc..12eee48446af 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
@@ -360,6 +360,7 @@ static u32 idpf_psp_keys_deleted(struct idpf_adapter *adapter, u32 deleted)
 	sub = min_t(u32, deleted, max(atomic_read(&psp->keys_lost), 0));
 	atomic_sub(sub, &psp->keys_lost);
 	atomic_add(sub, &psp->keys_removed);
+	atomic_sub(sub, &psp->sadb_used);
 
 	return sub;
 }
@@ -404,6 +405,7 @@ static void idpf_psp_delete_done(struct idpf_adapter *adapter,
 	struct idpf_psp_tx_key *key, *tmp;
 
 	atomic_add(removed, &adapter->psp.keys_removed);
+	atomic_sub(removed, &adapter->psp.sadb_used);
 	idpf_psp_delete_settled(adapter, lost, timed_out);
 	if (lost)
 		net_warn_ratelimited("%s: %u SA indexes couldn't be deleted\n",
@@ -661,6 +663,8 @@ static void idpf_psp_insert_late(struct idpf_adapter *adapter,
 			continue;
 
 		atomic_inc(&adapter->psp.insert_late);
+		/* The SA index is used until it is deleted */
+		atomic_inc(&adapter->psp.sadb_used);
 		key = idpf_psp_tx_key_alloc();
 		if (!key) {
 			atomic_inc(&adapter->psp.keys_lost);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

