Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E740606A333
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 21:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3NH6PC9Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eD7XA9+b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40995864DA;
	Thu,  3 Dec 2026 21:16:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kG1Y8030Vj_v; Thu,  3 Dec 2026 21:16:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 64096864E3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796332592;
	b=NHoYAiIyIXURs/9OU8c4Ki6p0aBSxn3wYwPYRS/9Z6y3gxD2qRJpzeZWja6NYUqt5KDq
	 iYyQnF6INvmekyD7WEEObCHqQ6Uo2taiTSuSamldWBjnEP5Oa/1jaseVzZI2Q6VRe/nH+
	 irUerujKnFNcnyUF+Kap8lYBuoLicEPQlyqIAYIbBcujKj5LIgTbEJOy9JhkUYjFN+N/C
	 yI+IRCOPStm3S+XPabUJatpKeN9K7ba6tgXhTuUzPxvI0K3rpnQjZN0tzlNF6/Lz0DBGQ
	 5sl1fi03acBTL9Arl473fXuZwbwYPEWr/pe4hG+lXOIJ4cl+msNQJHhFY4b2j9Mxghg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796332592;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sZSOzmYvglqwEIwSCRx/gkw/IALY3brDcrNNa/fm4NU=;
	b=fVtejyJstjhzQPYihVncgtldKzXIo1OiSYYQWrJUoj+AoSfSLD7tbGVa1lb++yUbGhXq
	 eCMRSuWwpzz1cNiMZfrOKtlEjbfNkZkiFNHVaN8vexhwft6jJOSd2nx8qN5QJw90FOURB
	 SgOqsigTpR4Tf3x3uUW2qba0PPQzYWIu4i7pxuqwFRlQtWMKSgqIitjbAYPreOyPClqDu
	 wkONxwgqHrHjg1Eagg3nJnp681fP1XJpdLek6FvmKI7GhMqQrp0B9fegsYyc/H4SMawfG
	 NFShRReA7NvTEul8dn2jKxeBzCWfU15sIkfii6e9IRBvefBDNS3yCMPr3mzT/TJyOlA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796332592;
	bh=sZSOzmYvglqwEIwSCRx/gkw/IALY3brDcrNNa/fm4NU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=3NH6PC9QNMvXrdyoSx8VkCUimaTEIlt3RYtgMSolKzwIU+FT1APXIi2xicAjaMkCY
	 6QjftX8Y+0Qg+PCWDgZiVHrtCcvshiz6rMiB42uaZQOFvIPhAGJ31A2D8Wha4ONcAM
	 f2xOkc8Kb0DxImZMwS0er4smDDD8gPagaiqPcNQ8/iikPNzYK7XchQzpxlist7k799
	 mTorz4fMr29+jSPhC6oRka3hTpjz8sM/HXTCAgY3Kjwy3+yjGaY57S8dASN3YGCKHc
	 onqM6Nr3rFGuyawKx+MKXAgVpWYpZ77yDGxtYPtiDMeP9Uq+1D1YIyu65WOA+uJ7m6
	 t5x2Eo8szMEPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 64096864E3;
	Thu,  3 Dec 2026 21:16:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A553B932
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 21:16:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9522D6170B
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 21:16:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AUO9fNRpwy_U for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 21:16:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 78F83616FB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=emmaonana18@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=eD7XA9+b
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 78F83616FB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 21:16:28 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4a3ac4ac65bso28915f8f.2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 03 Dec 2026 13:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796332587; x=1796937387; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sZSOzmYvglqwEIwSCRx/gkw/IALY3brDcrNNa/fm4NU=;
 b=eD7XA9+b1VKx+aAglUguMaHUfHTLhM+AfB/EisgH0SvfldABbyhIwdxokC/sWOdu39
 A89CUGSbVYNKKg4F1VvqMEAk4xckrkE2vOTZ97t+AxqI9cvLOY0JWXq2mNFI/CNHG7yy
 I2sBJB64sxgkF1lYEqrdV5VCRNkSpv3dLvL2g8xBqhlBxn1kUSwcU3XMuyI47VCeHZ6g
 ZQCCIHXRjvU0KARGyCnrK2CJgaNri1IZxE7C5tAjFls9tqg0i7Q8mIvTwFRmqji1WbQZ
 zZfkgM1udT9L0Nsr0xudvdUWf0TpCGEmc5/aCOusWiipmjeDd/TsSpbXL7sdvlho9lhB
 cZDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796332587; x=1796937387;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sZSOzmYvglqwEIwSCRx/gkw/IALY3brDcrNNa/fm4NU=;
 b=ZdDt9yRoDDAE6g4n7wIYoxp0oKE+80HlkuvcD1YAhnXYZaad0c5Syq4p6dZWJz0PAy
 rsmLr5m4XPHUZ6O2kmblg8x7Vm8swCe6HrzsCrXsbXnib36ulwoVzaZCDTWsHgB6keUi
 Z8Wni0xYVxo80RMveWuuMdFFuUu5lDJVZEaUtlM8rNp+QN1dfmn01d/KVC40Bh8enB08
 TSPBaT/ILlhLQNazDF6wZw4TJtrvGwlT1PyFoGUlhbKdpUKbk1cbNOAgLt9yIlDSNpV9
 lmwZfUZF/yAv5+PTrRmbfL+0qU5j0ASIRbgGn/LvA/SjonEqkFar+hK4V7aoQneFrVAb
 vp6w==
X-Forwarded-Encrypted: i=1;
 AL+hErEv28pWSKnVeZPlqXTo21WXLyNdTEO2hMI7fV0/JozY1il8K6q+bJ0NEc/kLoZ2zRRKkwonyvd3SOrjWeanijk=@lists.osuosl.org
X-Gm-Message-State: APuU4Z9JSwMFeX5fay/966n8HLJg9o/LbB/HCuVqIQ1/Rd5Xdbw1I61k
 jIw3205/94NTKKF6NwRPwGl3IgJ8CgwA7cy4/619JbV+OQwt4spZSoXr
X-Gm-Gg: AZFdTZct9yqo5VXpOuxWjzhR0rDtFIpGM0vdUNac7DbKoyAM7yY1cWUb8EiLXbE5Gbi
 QqTqbq3nxJdZiz9wm9dv9loWpTaNyUffPfQz6lF+Kt8HtLC4yNjzxfCRjmuoY1IiaMg9pRdN59t
 NcY7kL0x/HhdW17UtaVImJ087RkkWLB4MkFaSTui9G2zw+Htoy1C8WXjjArk16cLEy7bYBmzH8M
 6oScS8H5/8JJFWVqL2CnmXSyM6/Mbq9RPbo3VnwWTixLnNvYPNvBvxRrXAgY0YU1kPf0X2dipfR
 aMfnKPT8oVw9zC6OF7CrI1jj8VAeD4N20wJ6uEZ69CfNu4869b+wsA9WcI3lnISpTkoyNDRLTwI
 69tfQdUK9SBFdqbVQlEoBlucTP/BAVRChMl+ttY2UE2hBnoHlm/sRIQuZdE5ZsrKu2j+Izse3vY
 xZCggbxIXJsWuq0pc3fC45bZZIp6b+JXpzkTx1lCBI+xaiAXOHotdFcHWp4a3geqqQ7jigTIIcm
 e041QU5uGWMSeMBjF9kzBspzG+mo6ExbanpusjAiuj5c0PO21DiiznNdgtTd2a9MoZOy2pmJbMR
 ybrO6pk46TTUkKSiFPz9ua2HWJcjMXDeyhcpwFMqGueYTUKcDNmpq8IV36I21lQIMJEXNnlAAA=
 =
X-Received: by 2002:a05:6000:460c:b0:48d:f1b3:7e82 with SMTP id
 ffacd0b85a97d-4d1dcfd4ebcmr306878f8f.0.1796332587004; 
 Thu, 03 Dec 2026 13:16:27 -0800 (PST)
Received: from Nuel20.localdomain ([105.112.213.213])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ace7csm1302412f8f.14.2026.12.03.13.16.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:16:26 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 mchehab@kernel.org, aleksander.lobakin@intel.com,
 aleksandr.loktionov@intel.com, tudor.ambarus@linaro.org,
 bvanassche@acm.org, takano32@gmail.com,
 Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Subject: [PATCH v4] docs: kdoc: fix struct_group_tagged() parsing regression
Date: Thu,  3 Dec 2026 22:16:16 +0100
Message-ID: <20261203211616.10272-1-emmaonana18@gmail.com>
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
Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
---
v4:
  - Rebase onto docs-next; drop the Assisted-by tag.
v3: https://lore.kernel.org/all/20261129114700.12614-1-emmaonana18@gmail.com/
  - Previous posting.
 tools/lib/python/kdoc/kdoc_parser.py  |  4 ++-
 tools/lib/python/kdoc/xforms_lists.py |  2 +-
 tools/unittests/test_kdoc_parser.py   | 37 +++++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/tools/lib/python/kdoc/kdoc_parser.py b/tools/lib/python/kdoc/kdoc_parser.py
index ef5879b05308b..4bc36fba5fa8a 100644
--- a/tools/lib/python/kdoc/kdoc_parser.py
+++ b/tools/lib/python/kdoc/kdoc_parser.py
@@ -637,7 +637,9 @@ class KernelDoc:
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
index fa380055191c5..52415ef211538 100644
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
index 709455a4b39c7..21462a1c391b6 100755
--- a/tools/unittests/test_kdoc_parser.py
+++ b/tools/unittests/test_kdoc_parser.py
@@ -567,6 +567,43 @@ class TestContextLockStruct(GenerateKdocItem):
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
 class TestUnusedWarnings(GenerateKdocItem):
     """
     Test that the parser itself only emits warnings of discarded entries.
-- 
2.43.0

