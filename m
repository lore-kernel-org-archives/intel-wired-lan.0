Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD53606CB01
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zK3mlDeK;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UFMMBEeW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 10C6F82103;
	Wed, 16 Dec 2026 10:23:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D2cTjMiAyl8Q; Wed, 16 Dec 2026 10:23:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 36528820FE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416634;
	b=UHGp5/QewEEZk+6wy9IABR/BZ+lvVsoqiJ0q28Yo45aaOYZH4cbV7sYk55EaoeWWDU6V
	 o7ziMX6yjRpWqRTHwFXP56fDhQ7LruoSd6ZMRFztktthc8C1yO9zlrOeGhC2kWxBCGqYY
	 w8ZUnuk7GH6GZU+3P6UsBwMMYycGZgCBLjfoulALtXA12TVUP2BEPIQAXR4piN+11f+iz
	 XYT1CLLUxhSL6HAkGpWGyoeGbIczmcQaw3/qLB7M2E+J1IUia+PmdGLRUWzeuD9mEeGXF
	 9ppDz0n5wWkx8BX+EBMBrtLr/xOQAluf9MmdQy5nXYTvK20359l21bda9wNMdF9Y7Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416634;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=m/GvghWYmJlpD7C36Euz1vcMBIm9S3OXAEHpFVddKP4=;
	b=JJ6cuUhh5MIfFa3zxKH1nleDerqKzgH2Cdf8qxKzl2ABF0yex8XHML4LsgbopjXlDBPr
	 WHWj6zOqV/jHTYZ8W/wXypq6o/+yX61kIVEpWud5WWkrFVqTl1VBogAEc0BpNQLnSpuXb
	 AlTU3WalU6qZPTQRVQ79epjs6Nff4O7JYPZ/hQr1BoDx3ISTbq7lHMbaRoXHeJodJvExt
	 oQeJDRxCZwED7uIa4FHO95fKbU9O4Tbj16f4qW47cG7OBykNQtpKz35qKgCYRnI4gzzw7
	 MqP+9i5oh0pkXuscyo862w0WJce7dv9rBuqsaNm/FMsAaY27zpOXpIHJGe1deOO1PWg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416634;
	bh=m/GvghWYmJlpD7C36Euz1vcMBIm9S3OXAEHpFVddKP4=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zK3mlDeKVvqqS/yewRubdiP0FGNHR8e9rzf5sTCOjAD9SazNcfK+0zQJdwwQhR01C
	 wWkd0qtPnPtdB+i3DLuB3lsSbTPnGs+ZekODNGhKbm4KoZk73urbMU/+eS6wzlE1NW
	 svMOU+buFoHGLjhQ1u2hH8n2OX0y/LWFX4mvYu/hCwFphDyFKsFpIdeOi4xejfTn6e
	 gpEmsZFzyeBdxOqKHuLx/aVLToLr8S9SqMQTG8F9EIhiBn/IvNeideUaENdzhxACVn
	 WW1u6Tz3OjAUut7Fcnb94m+pYrFmBIHXUrXXhg0URYaXXodhWKOr5RQSG0BmXtzU0U
	 tLWv8f2CEu9kA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 36528820FE;
	Wed, 16 Dec 2026 10:23:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F21B7111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F011860DE0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0uRIFFOJ5RWQ for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:23:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0F2656064E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::746"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::746; helo=mail-qk1-x746.google.com;
 envelope-from=3smyiawukd2kzahupnvvnsl.jvtpuals-dpylk-shuspzaz.vzbvzs.vyn@flex--stani.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=UFMMBEeW
Received: from mail-qk1-x746.google.com (mail-qk1-x746.google.com
 [IPv6:2607:f8b0:4864:20::746])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0F2656064E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:47 +0000 (UTC)
Received: by mail-qk1-x746.google.com with SMTP id
 af79cd13be357-94c92342b0dso285513685a.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 02:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797416627; x=1798021427; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=m/GvghWYmJlpD7C36Euz1vcMBIm9S3OXAEHpFVddKP4=;
 b=UFMMBEeWrIvDlSrsNJMLVmqgi5fxtqLxzdhzmwHbYWAHZc8CbSqHhHKfT97TVXTD71
 nds9gNJTJoNsbSjigiI/gUCj1frthu8KKWsQGQ5VtF6ZFLOJw7arPfkQWYWH6NXdd4RW
 gjrMFPQfRm6sbIGbMFqc7chQ1/XGQWKTkussX3jl6yslMrKnqnwIlsVNQlf8FhMAQaue
 2lran+NnEISlc9X3+mHTCuMUWAed1ZX18ZA4jTysRk7NirHP3fOkAmYfyv0viQhQrSdR
 2eFzSIU1wV/YsHxvznQa/x3AyYWxp9vm5arM5OGcgy91YHwaC1KMcqm0YPLP4kQ5B5mH
 ring==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416627; x=1798021427;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m/GvghWYmJlpD7C36Euz1vcMBIm9S3OXAEHpFVddKP4=;
 b=Dce0EIsb0kV/3ENrbSc2Nz+p+kGdXqSP444dKLRaaY9YmmB/M/PKxsWcV5psNI5XnV
 JVKaublH+grNHxmzJEXQoy0QoM3wInU5FpHgf539UND2V/g4uhJhSj9TPi0hCk9h72cU
 fcLKDRj883JqMGIY2sGs8UC0elZUUOaYdC0GD3VVt7pu9dwkjmiQO9uBZM2/Cm14+HKY
 sUqxitn+10wqLPtH0EQt/3zcgVM2IZC46c43dFFJCi5aT4zgA4jwqeVlNkU4me3m4pXr
 l3OTeJiGY23+PQokn1QNEN57XaePT2GOBh0zKpgZ67+n6zaKTxxxjRqG68JQZPohUSxF
 WcZw==
X-Forwarded-Encrypted: i=1;
 AL+hErFSwW/sRCwO8eHGlyXv8ctMlkHG5isy61GV7dXPN15MCC196Z6LR9YmoqRBA7iSjwsdr6oUJPAnodgxDl9wejM=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEKjQZmsTURtpopOljJk584OCYP3OmFG5e0ZY3XZWhWbTE9bbt6
 6sq9GqiswNIeGANlm/clQVg6bNOAU8zk3RWQ34pYwBR/VR1Yw2S03S85TFB1y44vifsd6i6mnMs
 l2Q==
X-Received: from qvbdi3.prod.google.com ([2002:ad4:58e3:0:b0:923:ad61:b41])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:3727:b0:949:3066:5551
 with SMTP id af79cd13be357-94d812c9b5fmr280260485a.79.1797416626494; Wed, 16
 Dec 2026 02:23:46 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:27 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-11-stani@google.com>
Subject: [PATCH iwl-next v2 10/14] idpf: psp: add psp tx key state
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TX keys are inserted into the SADB asynchronously: the SA index of a
key is only known when the CP replies. Add struct idpf_psp_tx_key, the
reference counted state of a TX key, stored in the driver data of its
PSP association in a later patch:
- idpf_psp_tx_key_alloc(), idpf_psp_tx_key_get() and
  idpf_psp_tx_key_put(). The TX path reads the SA index of the key
  under RCU: the key is freed after an RCU grace period.
- The SA index is IDPF_PSP_IDX_IN_PROG while the insertion is pending,
  IDPF_PSP_IDX_ERROR if it failed and IDPF_PSP_IDX_DELETED once the key
  was deleted, see idpf_psp_idx_valid().
- idpf_psp_saidx_ok() checks the SA indexes returned by the CP against
  the SA index width negotiated for the adapter.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 51 +++++++++++++++++++
 drivers/net/ethernet/intel/idpf/idpf_psp.h    | 31 +++++++++++
 .../net/ethernet/intel/idpf/idpf_psp_def.h    | 30 +++++++++++
 3 files changed, 112 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index c82dd9d5b000..59a3e45b07cc 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -115,6 +115,57 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 	WRITE_ONCE(psp->enabled, true);
 }
 
+/**
+ * idpf_psp_tx_key_alloc - Allocate the state of a PSP TX key
+ *
+ * Return: the TX key with a reference, NULL if it couldn't be allocated.
+ */
+struct idpf_psp_tx_key *idpf_psp_tx_key_alloc(void)
+{
+	struct idpf_psp_tx_key *key;
+
+	key = kzalloc_obj(*key);
+	if (!key)
+		return NULL;
+
+	kref_init(&key->ref);
+	spin_lock_init(&key->lock);
+	key->idx = IDPF_PSP_IDX_IN_PROG;
+
+	return key;
+}
+
+/**
+ * idpf_psp_tx_key_free - Free the state of a PSP TX key
+ * @ref: reference count of the TX key
+ */
+static void idpf_psp_tx_key_free(struct kref *ref)
+{
+	struct idpf_psp_tx_key *key = container_of(ref, struct idpf_psp_tx_key,
+						   ref);
+
+	/* The TX path may still read the SA index of the key */
+	kfree_rcu(key, rcu);
+}
+
+/**
+ * idpf_psp_tx_key_get - Get a reference on a PSP TX key
+ * @key: the TX key
+ */
+void idpf_psp_tx_key_get(struct idpf_psp_tx_key *key)
+{
+	kref_get(&key->ref);
+}
+
+/**
+ * idpf_psp_tx_key_put - Release a reference on a PSP TX key
+ * @key: the TX key
+ */
+void idpf_psp_tx_key_put(struct idpf_psp_tx_key *key)
+{
+	kref_put(&key->ref, idpf_psp_tx_key_free);
+}
+
 /**
  * idpf_psp_set_config - Set the PSP device configuration
  * @psd: PSP device
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.h b/drivers/net/ethernet/intel/idpf/idpf_psp.h
index f4f7dd735498..cf67064ee023 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.h
@@ -15,6 +15,37 @@ void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
 void idpf_psp_rotation_event(struct idpf_adapter *adapter,
 			     const struct libie_ctlq_msg *ctlq_msg);
 
+struct idpf_psp_tx_key *idpf_psp_tx_key_alloc(void);
+void idpf_psp_tx_key_get(struct idpf_psp_tx_key *key);
+void idpf_psp_tx_key_put(struct idpf_psp_tx_key *key);
+
+/**
+ * idpf_psp_saidx_ok - Check an SA index returned by the CP
+ * @adapter: private data struct
+ * @saidx: the SA index
+ *
+ * Return: true if @saidx fits in the SA index width negotiated for the
+ * adapter, false otherwise.
+ */
+static inline bool idpf_psp_saidx_ok(const struct idpf_adapter *adapter,
+				     u32 saidx)
+{
+	return saidx < BIT(adapter->psp.saidx_width);
+}
+
+/**
+ * idpf_psp_idx_valid - Check if the SA index of a TX key is usable
+ * @idx: SA index or state of a TX key, see struct idpf_psp_tx_key
+ *
+ * Only SA indexes checked with idpf_psp_saidx_ok() are stored in a TX key.
+ *
+ * Return: true if @idx is an SA index, false if it is a state.
+ */
+static inline bool idpf_psp_idx_valid(u32 idx)
+{
+	return idx <= IDPF_PSP_IDX_MAX;
+}
+
 #else /* !CONFIG_INET_PSP */
 
 static inline void idpf_psp_init(struct idpf_adapter *adapter) { }
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index 492622ae142a..bb83441bcca3 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -3,6 +3,8 @@
 #ifndef _IDPF_PSP_DEF_H_
 #define _IDPF_PSP_DEF_H_
 
+#include <linux/kref.h>
+#include <linux/spinlock.h>
 #include <linux/net/intel/virtchnl2.h>
 #include <net/psp.h>
 
@@ -12,6 +14,34 @@
 #define IDPF_PSP_SAIDX_WIDTH_21		21
 #define IDPF_PSP_SAIDX_WIDTH_26		26
 
+/* Largest SA index the driver supports. The SA indexes the CP returns are
+ * checked against the width negotiated for the adapter before they are used,
+ * see idpf_psp_saidx_ok().
+ */
+#define IDPF_PSP_IDX_MAX		(BIT(IDPF_PSP_SAIDX_WIDTH_26) - 1)
+/* States of a TX key without a usable SA index, see struct idpf_psp_tx_key */
+#define IDPF_PSP_IDX_NONE		(U32_MAX - 3)	/* no SA index */
+#define IDPF_PSP_IDX_IN_PROG		(U32_MAX - 2)	/* insertion pending */
+#define IDPF_PSP_IDX_ERROR		(U32_MAX - 1)	/* insertion failed */
+#define IDPF_PSP_IDX_DELETED		U32_MAX		/* key deleted */
+
+/**
+ * struct idpf_psp_tx_key - State of a PSP TX key
+ * @ref: reference count, held by the PSP association, see
+ *	 idpf_psp_tx_key_add(), and by the lists and the insert request the
+ *	 key is on
+ * @lock: protects @idx and @hw_idx updates, and @tx_queue
+ * @idx: SA index the TX path uses, or IDPF_PSP_IDX_IN_PROG,
+ *	 IDPF_PSP_IDX_ERROR or IDPF_PSP_IDX_DELETED. Read without @lock.
+ * @rcu: for freeing the key after the RCU readers of the TX path
+ */
+struct idpf_psp_tx_key {
+	struct kref ref;
+	spinlock_t lock;		/* protects the SA indexes and tx_queue */
+	u32 idx;
+	struct rcu_head rcu;
+};
+
 /**
  * struct idpf_psp_rx_key - PSP RX key allocated by the CP
  * @spi: SPI of the key
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

