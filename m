Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3841D606A685
	for <intel-wired-lan@archiver.kernel.org>; Sun, 29 Nov 2026 11:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=oHW4cpqy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vk5iebbk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1343180C04;
	Sun, 29 Nov 2026 11:47:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id isqPSigySJjc; Sun, 29 Nov 2026 11:47:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4234F80A82
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795952832;
	b=mEbZX7hOgF6ubIB43t85FG6nW2HR60C2d+c15y7C2NBFscqVRoHyBFbT9FeM3Wt23MrK
	 ubT/Zkt+EJby4xemwbgWMqZeJTTE7CT6C7cfEYnN3OlzKpJaBMSl3igsM63hzw2ksmudY
	 wJRa8o5TEHuVb335bP0DCelr4Ul6ox14W01Phupo7I/+NlbXlUzfzOdKMunwdIs4vcbHQ
	 zVydfEpYUrpOl5R7H/MbT3ykTSaIswBmwKmYsAgyAmc72kILtLUbtwZtvGs9MvB4Er5R8
	 9pOwHyICAsZcgM5aJtrcuSyxdVjxVkwDCZ7meD8KHETIu4yJ7z4TJ0AP9G6seQGFlxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795952832;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=A0fdAMKq1h/hDvYBbGi/4o1CzLWnLJDh8W8gB9lINds=;
	b=YUNdWC9OdJoLLO1XxDITxNs7naaBatgFNo2b9fWcaQ9NhmEs+/mHl0MtPvh34qOA9jtR
	 yLyuDpO03/+XIYbAPcmCPA9WM/Y0LF7I2WdZLNJHU0cC02acFKUTxMg3lwuJdCCYYBRCV
	 UktT1PgZinU3ZpgseJInY4BoOBGJyLjPzWhs6zm7QvNSzVr8BXZI8UyaXTojake8Jdhp+
	 6rXnH2ZcNLtDe6N5HGd48Ct6abctp3I8WGlwOo5w0QuUWqS6wLLvnHMyYutyLIcC9nX4E
	 rPThxVsrq+Xx37wkkYz0KFWdQuhhfvX51IYYVeagHcc2rjQ17bCPTovyHuC+yizhkKw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1795952832;
	bh=A0fdAMKq1h/hDvYBbGi/4o1CzLWnLJDh8W8gB9lINds=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=oHW4cpqynibBiIvatR8GlAPfsEyMIZNQUedr2fHure646mZNCB6hMk/pgc02ruLKt
	 gy2CNuOtkl84dAzjrlQiqqBVCDlpPZsuA1TsE0Ydc1ZE+Z9mobMs9u4sGYvSruPbr5
	 NDfT0FC5HWxMnR9WSnAevBDmPYGuRujWJaV4uZ2RKNAA5E5UFQ+kzV3Y3VctkJbHxI
	 sl+EyWcLMku76A+rvSlqn4OGLrAarFzOqWfefHO4tKO/a1IV+4BbHHxKx1J422ju/+
	 g+Qu0EiGuscSlMlduDvlmu6z3QvkSVGdzCR5uFNMPmZ3XPzrXD99ZLBDFOZsDwxkxh
	 x4NWoFFVgvCJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4234F80A82;
	Sun, 29 Nov 2026 11:47:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 08D79472
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 11:47:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E294C40068
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 11:47:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u6hqYx5lRBSE for <intel-wired-lan@lists.osuosl.org>;
 Sun, 29 Nov 2026 11:47:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A4F3840048
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=emmaonana18@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vk5iebbk
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A4F3840048
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 11:47:09 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c50692e6c0aso146566566b.3
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 03:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795952827; x=1796557627; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=A0fdAMKq1h/hDvYBbGi/4o1CzLWnLJDh8W8gB9lINds=;
 b=vk5iebbkXkXY2Qy8sLjltmHdC8zz2nSrEqZXDZ5ShwoloHyERq6GSjV4zadLAy31BI
 pd3YTmfWrH8DWTa7zarUxFW37JY8nS32zP/W2VLNrI6SpqhUiqYgMb/pMOi24SFqF50C
 7FY+dWS2sjY2fJAY/tg8Cj3GeUtfGk69/tdcuMtmWOX0RahydU5vHg1P/SuEjJHODKtp
 7C9rSACO4FOXzf0eLHbetGwhqH7PJZcV0wxD8XEfBPw9nhkfkEEWIR6VpVf6jmXWeKMJ
 qATKaoQVrZOzwmVwVECdigk+kMWG4QCDJ7PdRUPB7Qviy65Qy3qIzqC1K/w7uRafTyd0
 q/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795952827; x=1796557627;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A0fdAMKq1h/hDvYBbGi/4o1CzLWnLJDh8W8gB9lINds=;
 b=d+V18gNkIGKxFDWPkSeErGYqYXf7sOjfqMXcOnZppfmoEpxtnDbnsgRlNDIaPqcZFw
 UM3jaY2AVs6IenA1pxuZguKzw8S1odjlTodjOW9ZnNyjpoaK0ogWJ3kJzDnGQ5xlkP7E
 BZwVbczcGL1yEyzWpnXMj1vB9CdWE+H9YOkMxHcyMCyPwiqz+/r2NEyZVJSf4+luwBR/
 tVAC+ynSNrmH8Kdhobmu0mVaw6xSR3C4IpHhPUUGpTu2LEaBsw6ybiyPZ/pkUtacVihF
 jLzTyn9Py1/gPzHu/E5O9Mz0pAvpQKClK8wJeJL0QMrBD+VDpYwCgJv2I1OdvvJEgf9g
 A1hA==
X-Forwarded-Encrypted: i=1;
 AL+hErGEYAUFpm4+Xm4yHUc2aFSJyUJ4fpamVkqceFYx3GKJogbQRJxpJ6GT7473nmHcqYv3p8vrscecoc4IgdfcIFI=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/hJuuknWonRHs3EGa/8IltJqlmh7Oi4BESAWp21kRy9I2/h8sO
 Bw5Qc9pwQTMxJN5HlBOAtPD+mSxdtmYbbVih7cqHPibCWE0dEusOj+Vo
X-Gm-Gg: AZFdTZfUg94HkHcPptIk/rPXu2P0+qMTdYZ4lx5WAU2PWVWDI9HLqmwSUnYdNRbmY/5
 q/Q+uJSsiNuuSergKQrthNzarXdyRsltIHWtqBqvhsUscMxKGv9baAGW0+2/pgSOfKnVmSWYjQ6
 eq3uaJfT9cpFVNMCg38ttd270JdtckfPmeDOnXOLxvFWeWmH/f/5DttLBjGa212ga3fSPjvDqJc
 IEsh+5KIyPYxnCsm0bchY6QKoX8L8iJu2VRarAYHFcaG6prKY8/J1nLJ4jCf5JwVwnatEAow4Vn
 GgBs9Ue8AnX0/554HB7y0ogaL5Pz5wIefb7G5ot2msygh7o/43g+Dyd/JtDjk1AVwe5RXVUqr8Q
 TM9Ttw8Zv5XAL4SCSheOhoOxsvaYR16WWoftqsKCKYBcfg2fiNXtSAeyyeNozkVlhH/G2ZG9Fy5
 Y6mGGnVS+0mfG9pMtiurkvtlJxROJFN+OV1wDZeU3Rg9OObYNbnKc3CUebZivUCmbuBfAAMKwGW
 cFsUE5vUHRxD/JXGrdPzRwwqNNdjCqnrTBAzN7O2AOqmFo2mpSOSkhTUsETuqXSK9py8o2OtSt5
 pvLZbiNmF/7rYck3yiM3YP+jUJ9Fh8B0zGeLzf9IIXNYP/liaKYtB+SaihPI7FpC/5es3oLc/Sy
 roAMDQWuGVdZ8hScS
X-Received: by 2002:a17:906:26c5:b0:c51:3b84:6fb8 with SMTP id
 a640c23a62f3a-c513b84886cmr2144833166b.4.1795952827283; 
 Sun, 29 Nov 2026 03:47:07 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.21.47])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc73d3sm1045424866b.64.2026.11.29.03.47.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 03:47:06 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 mchehab@kernel.org, aleksander.lobakin@intel.com,
 aleksandr.loktionov@intel.com, tudor.ambarus@linaro.org,
 bvanassche@acm.org, takano32@gmail.com,
 Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Subject: [PATCH v3] docs: kdoc: fix struct_group_tagged() parsing regression
Date: Sun, 29 Nov 2026 12:46:57 +0100
Message-ID: <20261129114700.12614-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kernel-doc reports struct_group_tagged() members as excess because
the macro transformation rewrites it to an anonymous struct and drops their
member names.

Keep the tag and member name when transforming struct_group_tagged(). The
nested members are then recorded as names such as fast.order; accept the
existing unqualified @order documentation tag during validation.

Add a regression test based on struct page_pool_params.

Reported-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://lore.kernel.org/all/0cf8ea5f-418f-45f0-907c-3d1ed4f03e9f@infradead.org/
Fixes: 2f07ddbd5793 ("docs: xforms_lists: better evaluate struct_group macros")
Assisted-by: LLM
Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>

---
 tools/lib/python/kdoc/kdoc_parser.py  |  4 ++-
 tools/lib/python/kdoc/xforms_lists.py |  2 +-
 tools/unittests/test_kdoc_parser.py   | 37 +++++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/tools/lib/python/kdoc/kdoc_parser.py b/tools/lib/python/kdoc/kdoc_parser.py
index 80d4245acd172..54b4b7bb32de4 100644
--- a/tools/lib/python/kdoc/kdoc_parser.py
+++ b/tools/lib/python/kdoc/kdoc_parser.py
@@ -635,7 +635,9 @@ class KernelDoc:
                 continue
             if param_name.startswith("{unnamed_"):
                 continue
-            if param_name in self.entry.parameterlist:
+            if param_name in self.entry.parameterlist or \
+               any(actual.endswith('.' + param_name)
+                   for actual in self.entry.parameterlist):
                 continue
 
             hint = self.get_suggestions_hint(param_name, self.entry.parameterlist)
diff --git a/tools/lib/python/kdoc/xforms_lists.py b/tools/lib/python/kdoc/xforms_lists.py
index db23fb650ea85..a4c5b111d191f 100644
--- a/tools/lib/python/kdoc/xforms_lists.py
+++ b/tools/lib/python/kdoc/xforms_lists.py
@@ -62,7 +62,7 @@ class CTransforms:
         #
         (CMatch("struct_group"), r"struct { \2+ };"),
         (CMatch("struct_group_attr"), r"struct { \3+ };"),
-        (CMatch("struct_group_tagged"), r"struct { \3+ };"),
+        (CMatch("struct_group_tagged"), r"struct \1 { \3+ } \2;"),
         (CMatch("__struct_group"), r"struct { \4+ };"),
         (CMatch("context_lock_struct"), r"struct \1"),
     ]
diff --git a/tools/unittests/test_kdoc_parser.py b/tools/unittests/test_kdoc_parser.py
index 4baa78ca02b3f..d31967262d639 100755
--- a/tools/unittests/test_kdoc_parser.py
+++ b/tools/unittests/test_kdoc_parser.py
@@ -444,6 +444,43 @@ class TestContextLockStruct(GenerateKdocItem):
         self.assertEqual(entries[0].name, "debugfs_cancellation")
         self.assertEqual(entries[0].warnings, [])
 
+
+class TestStructGroupTagged(GenerateKdocItem):
+    def test_nested_struct_group_tagged_members(self):
+        source = """
+            /**
+             * struct page_pool_params - page pool parameters
+             * @fast: Fast path parameters.
+             * @order: Order of pages.
+             * @pool_size: Number of pages.
+             * @slow: Slow path parameters.
+             * @netdev: Net device pointer.
+             * @queue_idx: Queue index.
+             * @flags: Flags.
+             */
+            struct page_pool_params {
+                struct_group_tagged(page_pool_params_fast, fast,
+                                    unsigned int order;
+                                    unsigned int pool_size;
+                );
+                struct_group_tagged(page_pool_params_slow, slow,
+                                    struct net_device *netdev;
+                                    unsigned int queue_idx;
+                                    unsigned int flags;
+                );
+            };
+        """
+
+        kernel_doc = KernelDoc(self.config, "test.c", self.xforms)
+        patcher = patch('builtins.open', new_callable=mock_open,
+                        read_data=dedent(source))
+        with patcher:
+            _, entries = kernel_doc.parse_kdoc()
+
+        self.assertEqual(len(entries), 1)
+        self.assertEqual(entries[0].warnings, [])
+
+
 #
 # Class and logic to create dynamic tests from YAML
 #

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.43.0

